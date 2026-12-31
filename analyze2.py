import struct, glob, os, collections

def parse_records(data,hdr):
    r=[]
    i=0x80
    while i+80<=hdr:
        k=data[i]
        marker=data[i+14]|data[i+15]<<8
        x,y,w,h=struct.unpack_from('<HHHH',data,i+20)
        if 0x8000<=marker<=0x80FF:
            r.append((k,x,y,w,h))
        i+=80
    return r

files=sorted(glob.glob('apk_extracted/assets/yugg/digital/*.dial'))
kind_count=collections.Counter()
dial_kinds={}
for f in files:
    data=open(f,'rb').read()
    hdr,cnt=struct.unpack_from('<II',data,8)
    recs=parse_records(data,hdr)
    kinds=sorted(set(k for (k,_,_,_,_) in recs))
    dial_kinds[os.path.basename(f)]=kinds
    for (k,_,_,_,_) in recs:
        kind_count[k]+=1

print("num dials",len(files))
print("kind -> total records")
for k,n in sorted(kind_count.items()):
    print(f"  {k}: {n}")
