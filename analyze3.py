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

def elements(data,hdr):
    r=[]
    i=0x80
    while i+80<=hdr:
        k=data[i]
        marker=data[i+14]|data[i+15]<<8
        x,y,w,h=struct.unpack_from('<HHHH',data,i+20)
        if 0x8000<=marker<=0x80FF and w>0 and h>0:
            r.append((k,x,y,w,h,i))
        i+=2  # step 2 like original? Actually original steps 2 then checks
    return r

# fix: original steps by 2
def elements2(data,hdr):
    r=[]
    i=0x80
    while i+80<=hdr:
        k=data[i]
        marker=data[i+14]|data[i+15]<<8
        x,y,w,h=struct.unpack_from('<HHHH',data,i+20)
        if 0x8000<=marker<=0x80FF and w>0 and h>0 and x+w<=140 and y+h<=170:
            r.append((k,x,y,w,h))
        i+=2
    return r

files=sorted(glob.glob('apk_extracted/assets/yugg/digital/*.dial'))
# Aggregate: for each kind, collect (w,h) of elements and group sizes
kind_groups=collections.defaultdict(collections.Counter)
kind_positions=collections.defaultdict(list)
for f in files:
    data=open(f,'rb').read()
    hdr,cnt,es=parse(data)
    els=elements2(data,hdr)
    # image groups from entries type 10
    groups=[]
    cur=None
    for e in es[1:]:
        if e['type']!=10:
            cur=None; continue
        if cur and cur[0]==(e['w'],e['h']):
            cur[1].append(e['i'])
        else:
            cur=((e['w'],e['h']),[e['i']]); groups.append(cur)
    # for each element, find nearest group by size match
    for (k,x,y,w,h) in els:
        kind_positions[k].append((w,h))
        # find groups with same w,h
        matching=[g for g in groups if g[0]==(w,h)]
        gc = len(matching[0][1]) if matching else 0
        kind_groups[k][(w,h,gc)] += 1

print("KIND -> element (w,h) counts and matching group image-counts:")
for k in sorted(kind_groups):
    print(f"  kind {k}:")
    for (wh),n in kind_groups[k].items():
        print(f"      elemSize={wh[0]}x{wh[1]} groupImgs={wh[2]} : {n} elements")

