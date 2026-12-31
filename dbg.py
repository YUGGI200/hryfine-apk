import struct, glob, os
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
f='apk_extracted/assets/yugg/digital/92EA.dial'
data=open(f,'rb').read()
hdr,cnt,es=parse(data)
print("hdr",hdr,"cnt",cnt)
print("entries:")
for e in es:
    print(" ", e['i'], 'type',e['type'],'nt',e['nt'],'wh',e['w'],e['h'],'sz',e['sz'])
print("elements:")
for e in elements2(data,hdr):
    print(" ", e)
