import struct, glob, os, collections

def parse(d):
    hdr,cnt=struct.unpack_from('<II',d,8); base=hdr+cnt*16; es=[]
    for i in range(cnt):
        p=hdr+i*16; e={'i':i,'type':d[p],'nt':d[p+1]}
        e['w'],e['h']=struct.unpack_from('<HH',d,p+4)
        e['sz'],e['off']=struct.unpack_from('<II',d,p+8)
        es.append(e)
    return hdr,cnt,base,es

def elements(d,hdr):
    r=[]
    for i2 in range(128,hdr-1,2):
        v=d[i2]|d[i2+1]<<8
        rec=i2-14
        if 32768<=v<=33023 and rec>=126 and rec+80<=len(d):
            k=d[rec]; x,y,w,h=struct.unpack_from('<HHHH',d,rec+20)
            r.append((rec,k,x,y,w,h))
    return r

files=sorted(glob.glob('apk_extracted/assets/yugg/digital/*.dial'))
kind_counter=collections.Counter()
per_dial={}
for f in files:
    data=open(f,'rb').read()
    hdr,cnt,base,es=parse(data)
    els=elements(data,hdr)
    kinds=sorted(set(k for (_,k,_,_,_,_) in els))
    per_dial[os.path.basename(f)]=kinds
    for (_,k,_,_,_,_) in els:
        kind_counter[k]+=1
    # also layout byte
print("num dials:", len(files))
print("kind counts across all element records:")
for k,n in sorted(kind_counter.items()):
    print(f"  kind {k}: {n}")
print()
# show dials with unusual kinds (not in {1,2,4,8,9})
print("dials with kinds outside {1,2,4,8,9}:")
for name,kinds in per_dial.items():
    odd=[k for k in kinds if k not in (1,2,4,8,9)]
    if odd:
        print(f"  {name}: {kinds} odd={odd}")
