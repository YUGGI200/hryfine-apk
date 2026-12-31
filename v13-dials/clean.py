from dial import *; import struct, os
from PIL import Image
SRC='/tmp/b/v12x/assets/yugg/digital/'; OUT='/tmp/b/w/digital/'; os.makedirs(OUT,exist_ok=True)
ALL='9274 9275 9292 9293 9295 9297 9299 929A 929B 929E 92A1 92A2 92A4 92BA'.split()
ROLE={}
def add(n,r): 
    for x in n.split(): ROLE[x]=set(r.split())
add('92BB','week'); add('92D9 92DA 92DC 92DD 92DE 92DF','week time'); add('92E0 9306 942B 942C 942D 942E 944E','date time')
add('92E1 92ED 9308 9431 9434 943B 944B 944F 9454 9455 9457','time'); add('92EA 92EB','week date'); add('942F 9450 9433 9436','time week'); add('9430','time week date')
def dist(a,b): return sum((p-q)**2 for p,q in zip(a,b))**.5
def to565(c):
    r,g,b=c; return (r>>3)<<11|(g>>2)<<5|(b>>3)
def encode(px,w,h):
    runs=[]
    i=0
    while i<len(px):
        j=i+1
        while j<len(px) and px[j]==px[i]: j+=1
        runs.append((px[i],j-i)); i=j
    save={}
    for v,n in runs: save[v]=save.get(v,0)+(3 if n>=2 else 2)
    tab=[v for v,s in sorted(save.items(),key=lambda t:(-t[1],t[0])) if s>4][:64]
    ix={v:i for i,v in enumerate(tab)}
    out=bytearray(); lit=[]
    def flush():
        if lit:
            out.append(len(lit))
            for v in lit: out.extend((v>>8,v&255))
            lit.clear()
    for v,n in runs:
        k=ix.get(v)
        if k is not None and (k<4 or n>=2) or (k is None and n>=2):
            flush()
            while n>0:
                if k is None: m=min(n,63); out.extend((128|m,v>>8,v&255))
                elif k<4 and n<=15: m=n; out.append(64|k<<4|n)
                else: m=min(n,255); out.extend((192|k,m))
                n-=m
        else:
            for _ in range(n):
                lit.append(v)
                if len(lit)==63: flush()
    flush()
    t=bytearray()
    for v in tab: t.extend((v>>8,v&255))
    return len(t),bytes(t),bytes(out)

def roles_of(d,hdr,es):
    """map group index -> (role, candidate positions)"""
    G=groups(es); R=elements(d,hdr); res=[]
    for (gw,gh),ids in G:
        role=None; pos=[]
        for rec,k,x,y,w,h in R:
            r={1:'time',2:'time',4:'time',8:'date',9:'week'}.get(k,'other')
            if len(ids)>=10 and w and gw*2<=w and (h==gh or (k==2 and h<gh and (gw,gh)==G[0][0] or k==2 and h<gh)):
                n=max(2,round(w/gw))
                if n>4 or not (n*gw<=w<=n*gw+10): continue
                if k in (1,2,8) and n!=2: continue
                step=gw+(w-n*gw)//(n-1)
                pos+=[(x+step*i,y) for i in range(n)]; role=role if role in('time','date') and r=='other' else r
            elif k==4 and len(ids)==1 and (w,h)==(gw,gh): pos.append((x,y)); role='time'
            elif len(ids)!=1 and k!=4 and len(ids)<10 and (w,h)==(gw,gh): pos.append((x,y)); role=r
            elif len(ids)==1 and (w,h)==(gw,gh): pos.append((x,y)); role=role or r
        res.append((role,pos,(gw,gh),ids))
    return res

T=26
def clean_image(cols,w,h,art,pos,outline=False,key=None):
    # pick background: the original dial art at the position that explains the most pixels
    best=None
    for x,y in pos:
        bg=[art[min(159,y+j)*128+min(127,x+i)] for j in range(h) for i in range(w)]
        sc=sum(dist(c,b)<T for c,b in zip(cols,bg) if c is not None)
        if best is None or sc>best[0]: best=(sc,bg)
    border=[cols[j*w+i] for j in range(h) for i in range(w) if (i in(0,w-1) or j in(0,h-1)) and cols[j*w+i] is not None]
    if border:
        mode=max(set(border),key=lambda c:sum(dist(c,o)<T for o in border))
        msc=sum(dist(c,mode)<T for c in cols if c is not None)
        if best is None or msc>best[0]*1.15: 
            if sum(dist(mode,o)<T for o in border)>len(border)*.25: best=(msc,[mode]*(w*h))
    if key is not None: best=(0,[key]*(w*h))
    if best is None: return cols,0,[]
    bg=best[1]
    clear=[c is None or dist(c,bg[i])<(17 if min(bg[i])>215 else T) for i,c in enumerate(cols)]
    # near-background patches sealed inside a glyph (e.g. white fill on a pale card) are glyph, not background
    seen=set()
    for s0 in range(w*h):
        if not clear[s0] or s0 in seen: continue
        comp=[s0]; seen.add(s0); k=0; edge=False
        while k<len(comp):
            x,y=comp[k]%w,comp[k]//w; k+=1
            edge=edge or x in(0,w-1) or y in(0,h-1)
            for p,q in((x+1,y),(x-1,y),(x,y+1),(x,y-1)):
                j=q*w+p
                if 0<=p<w and 0<=q<h and clear[j] and j not in seen: seen.add(j); comp.append(j)
        ds=[dist(cols[j],bg[j]) for j in comp if cols[j] is not None]
        if not edge and ds and min(bg[comp[0]])>215 and sum(ds)/len(ds)>13:
            for j in comp: clear[j]=False
    if outline:
        # white digits with a coloured outline on a pale card: split by the outline
        soft=[c is None or dist(c,bg[i])<55 for i,c in enumerate(cols)]
        clear=[False]*(w*h); seen=set(); lim=max(8,.45*dist(bg[0],(255,255,255)))
        for s0 in range(w*h):
            if not soft[s0] or s0 in seen: continue
            comp=[s0]; seen.add(s0); k=0; edge=False
            while k<len(comp):
                x,y=comp[k]%w,comp[k]//w; k+=1
                edge=edge or x in(0,w-1) or y in(0,h-1)
                for p,q in((x+1,y),(x-1,y),(x,y+1),(x,y-1)):
                    j=q*w+p
                    if 0<=p<w and 0<=q<h and soft[j] and j not in seen: seen.add(j); comp.append(j)
            ds=sorted(dist(cols[j],bg[j]) for j in comp if cols[j] is not None)
            if edge or not ds or ds[len(ds)//2]<lim:
                for j in comp: clear[j]=True
    share=sum(clear)/len(clear)
    out=list(cols)
    for i,c in enumerate(cols):
        if clear[i]: out[i]=None
    # defringe: edge pixels that are a blend of the old background and the glyph
    for i,c in enumerate(cols):
        if clear[i] or w<=10 or (outline and dist(c,bg[i])<55): continue
        x,y=i%w,i//w
        near=[(x+a,y+b) for a in(-1,0,1) for b in(-1,0,1) if (a or b) and 0<=x+a<w and 0<=y+b<h]
        if not any(clear[q*w+p] for p,q in near): continue
        wide=[cols[q*w+p] for p in range(x-2,x+3) for q in range(y-2,y+3) if 0<=p<w and 0<=q<h and not clear[q*w+p]]
        F=max(wide,key=lambda f:dist(f,bg[i]))
        v=[F[k]-bg[i][k] for k in range(3)]; u=[c[k]-bg[i][k] for k in range(3)]
        L=sum(t*t for t in v)
        if not L: continue
        a=sum(p*q for p,q in zip(u,v))/L
        off=dist(u,[a*t for t in v])
        if off<40 and a<0.5: out[i]=None
        elif off<40 and a<0.92: out[i]=F
    tile=[bg[i] for i in range(w*h) if clear[i]]
    return out,share,tile

lum=lambda c:.3*c[0]+.59*c[1]+.11*c[2]
# no relighting: glyphs keep their own colours so they stay visible on the dial art
LIGHTEN={}
def relight(done):
    """Dark lettering on a bright block vanishes once the block is gone: give every glyph of that
    role the block's colour (decided per role so digits stay consistent)."""
    swapped=[]
    for role in {r for r,*_ in done.values()}:
        ids=[i for i,v in done.items() if v[0]==role and v[4]]
        ink=sorted(lum(c) for i in ids if done[i][3]>3 for c in done[i][1] if c is not None)
        tile=[t for i in ids for t in done[i][2]]
        if not ink or not tile: continue
        med=tuple(sorted(t[k] for t in tile)[len(tile)//2] for k in range(3))
        if role and role in LIGHTEN.get(process.name,'').split():
            swapped.append(role)
            for i in ids:
                r,out,*rest=done[i]; done[i]=(r,[None if c is None else med for c in out],*rest)
    return swapped

def rebuild(d,new):
    hdr,cnt,base,es=parse(d)
    order=sorted(range(cnt),key=lambda i:es[i].off)
    def blen(e): return 2+4*d[base+e.off+1]+e.nt+e.sz if e.type==11 else e.nt+e.sz
    out=bytearray(d[:base]); data=bytearray(); prev=0; done={}
    for i in order:
        e=es[i]
        if e.off in done: off=done[e.off]
        else:
            assert e.off>=prev,(i,e.off,prev)
            data+=d[base+prev:base+e.off]
            off=len(data); done[e.off]=off; prev=e.off+blen(e)
            data+= new[i][1]+new[i][2] if i in new else d[base+e.off:base+prev]
        p=hdr+i*16
        if i in new:
            nt,tab,pay=new[i]; out[p+1]=nt; struct.pack_into('<I',out,p+8,len(pay))
        struct.pack_into('<I',out,p+12,off)
    return bytes(out)+bytes(data)+d[base+prev:]

def process(n):
    d=open(SRC+n+'.dial','rb').read(); hdr,cnt,base,es=parse(d)
    art=[rgb(v) for v in decode(d,base,es[0])]
    new={}; stats=[]; done={}
    for role,pos,(gw,gh),ids in roles_of(d,hdr,es):
        if n not in ALL and role not in ROLE[n]: continue
        for i in ids:
            e=es[i]; raw=decode(d,base,e)
            inverted = n=='92EA' and role=='date'
            cols=[None if v==0 and not inverted else rgb(v) for v in raw]
            outline=n in('92D9','92DA','929E') and role=='time' and gw>15
            out,share,tile=clean_image(cols,e.w,e.h,art,pos,outline,(255,255,255) if n in('9308','943B') and role=='time' else None)
            done[i]=(role,out,tile,e.w,not outline); stats.append((role,(gw,gh),share,len(pos)))
    process.name=n; process.swapped=relight(done)
    for i,(role,out,*_) in done.items():
        e=es[i]; px=[0 if c is None else (to565(c) or 0x20) for c in out]
        new[i]=encode(px,e.w,e.h)
    nd=rebuild(d,new)
    h2,c2,b2,es2=parse(nd)
    for i in range(c2):
        if es2[i].type!=10: assert nd[b2+es2[i].off:b2+es2[i].off+es2[i].nt+es2[i].sz]==d[base+es[i].off:base+es[i].off+es[i].nt+es[i].sz]; continue
        a=decode(nd,b2,es2[i])
        if i in new:
            nt,tab,pay=new[i]; assert len(a)==es2[i].w*es2[i].h
        else: assert a==decode(d,base,es[i])
    open(OUT+n+'.dial','wb').write(nd)
    return new,stats,len(d),len(nd)

if __name__=='__main__':
    names=sorted(set(ALL)|set(ROLE))
    miss=[n for n in names if not os.path.exists(SRC+n+'.dial')]
    print('not bundled',miss)
    for n in names:
        if n in miss: continue
        new,stats,a,b=process(n)
        seen={}
        for r,s,sh,np_ in stats: seen.setdefault((r,s,np_),[]).append(sh)
        print(n,a,b,process.swapped,' '.join('%s%s:p%d:%.2f'%(r,s,np_,sum(v)/len(v)) for (r,s,np_),v in seen.items()))
