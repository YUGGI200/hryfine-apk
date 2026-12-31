import struct, glob, os, collections

def parse(data):
    hdr,cnt=struct.unpack_from('<II',data,8)
    es=[]
    for i in range(cnt):
        p=hdr+i*16
        e={'i':i,'type':data[p],'nt':data[p+1]}
        e['w'],e['h']=struct.unpack_from('<HH',data,p+4)
        e['sz'],e['off']=struct.unpack_from('<II',data,p+8)
        es.append(e)
    return hdr,cnt,es

def groups(data,es):
    # DigitalCodec.groups(): consecutive type-10 same w/h
    g=[];cur=None
    for e in es[1:]:
        if e['type']!=10:
            cur=None; continue
        if cur and cur[0]==(e['w'],e['h']):
            cur[1].append(e['i'])
        else:
            cur=((e['w'],e['h']),[e['i']]); g.append(cur)
    return g

def elements2(data,hdr):
    r=[]
    i=0x80
    while i+80<=hdr:
        k=data[i]; marker=data[i+14]|data[i+15]<<8
        x,y,w,h=struct.unpack_from('<HHHH',data,i+20)
        if 0x8000<=marker<=0x80FF and w>0 and h>0 and x+w<=140 and y+h<=170:
            r.append((k,x,y,w,h))
        i+=2
    return r

def find_group_for(kind, el, gs):
    # returns (group_size_count, group_wh) or None
    w,h=el[3],el[4]
    if kind==4:  # colon: group with size 1, same w,h
        for gwh,ids in gs:
            if gwh==(w,h) and len(ids)==1:
                return (len(ids),gwh)
        # also any single? try size>=1 same wh
        for gwh,ids in gs:
            if gwh==(w,h):
                return (len(ids),gwh)
        return None
    if kind==9:  # weekday: group h match, size>=7
        best=None
        for gwh,ids in gs:
            if gwh[1]==h and len(ids)>=7 and gwh[0]==w:
                best=(len(ids),gwh); break
        if not best:
            for gwh,ids in gs:
                if gwh[1]==h and len(ids)>=7:
                    # width constraints not strictly
                    best=(len(ids),gwh); break
        return best
    # digit kinds: group h match, size>=10, w*2<=elw<=w*2+10
    best=None
    for gwh,ids in gs:
        gw,gh=gwh
        if gh!=h: continue
        if len(ids)<10: continue
        if gw*2<=w<=gw*2+10:
            best=(len(ids),gwh); break
    if best is None:
        # fallback: h match, size>=10, any width
        for gwh,ids in gs:
            if gwh[1]==h and len(ids)>=10:
                best=(len(ids),gwh); break
    return best

files=sorted(glob.glob('apk_extracted/assets/yugg/digital/*.dial'))
# kind -> Counter of (group_image_count, elem_w, elem_h)
kind_info=collections.defaultdict(collections.Counter)
for f in files:
    data=open(f,'rb').read()
    hdr,cnt,es=parse(data)
    gs=groups(data,es)
    els=elements2(data,hdr)
    for (k,x,y,w,h) in els:
        res=find_group_for(k,(k,x,y,w,h),gs)
        key = (res[0] if res else 0, res[1] if res else None, w, h)
        kind_info[k][key]+=1

for k in sorted(kind_info):
    print(f"kind {k}:")
    for key,n in kind_info[k].most_common():
        print(f"   groupImgs={key[0]} groupWH={key[1]} elemWH={key[2]}x{key[3]} : {n}")
