import struct
class E: pass
def parse(d):
    hdr,cnt=struct.unpack_from('<II',d,8); base=hdr+cnt*16; es=[]
    for i in range(cnt):
        p=hdr+i*16; e=E(); e.i=i; e.type=d[p]; e.nt=d[p+1]; e.w,e.h=struct.unpack_from('<HH',d,p+4); e.sz,e.off=struct.unpack_from('<II',d,p+8); es.append(e)
    return hdr,cnt,base,es
def decode(d,base,e):
    i=e.off+base; tab=[d[i+2*k]<<8|d[i+2*k+1] for k in range(e.nt//2)]
    i+=e.nt; end=i+e.sz; n=e.w*e.h; o=[]
    while i<end and len(o)<n:
        c=d[i]; i+=1
        if c<64:
            for k in range(c): o.append(d[i]<<8|d[i+1]); i+=2
        elif c<128: o+= [tab[(c>>4)&3]]*(c&15)
        elif c<192:
            v=d[i]<<8|d[i+1]; i+=2; o+=[v]*(c&63)
        else: o+=[tab[c&63]]*d[i]; i+=1
    o=o[:n]; o+=[0]*(n-len(o)); return o
def rgb(v):
    r=v>>11&31; g=v>>5&63; b=v&31
    return (r<<3|r>>2, g<<2|g>>4, b<<3|b>>2)
def elements(d,hdr):
    r=[]
    for i2 in range(128,hdr-1,2):
        v=d[i2]|d[i2+1]<<8
        rec=i2-14
        if 32768<=v<=33023 and rec>=126 and rec+80<=len(d):
            k=d[rec]; x,y,w,h=struct.unpack_from('<HHHH',d,rec+20)
            r.append((rec,k,x,y,w,h))
    return r
def groups(es):
    g=[];cur=None
    for e in es[1:]:
        if e.type!=10: cur=None; continue
        if cur and cur[0]==(e.w,e.h): cur[1].append(e.i)
        else: cur=((e.w,e.h),[e.i]); g.append(cur)
    return g
