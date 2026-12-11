import json
from model import *
st=json.load(open("stage3.json"))
W=8; OFF=128
def enc(xs, signed):
    v=0
    for i,x in enumerate(xs):
        y=x+OFF if signed else x
        assert 0<=y<256
        v|=y<<(W*i)
    return v
dec=[D[i][x] for i in range(120) for x in range(5)]
deci=[inv(D[i])[x] for i in range(120) for x in range(5)]
rA=[idx[mul(D[m],A)] for m in range(120)]
rS=[idx[mul(D[m],S)] for m in range(120)]
rF=[idx[mul(D[m],F)] for m in range(120)]
lS=[idx[mul(S,D[m])] for m in range(120)]
lA=[idx[mul(A,D[m])] for m in range(120)]
flat=lambda xss:[x for xs in xss for x in xs]
nat=dict(decT=dec,decInvT=deci,rAT=rA,rST=rS,rFT=rF,lST=lS,lAT=lA,vtT=st["vt"],ftT=st["ft"])
sg=dict(pVT=flat(st["pV"]),cTab=flat(st["c"]),kTab=flat(st["K"]),betaT=flat(st["B"]),zTab=flat(st["Z"]))
out=[]
for k,v in nat.items():
    out.append(f"/-- Generated table: {len(v)} unsigned bytes, little-endian. -/\ndef {k} : ℕ :=\n  0x{enc(v,False):x}\n")
for k,v in sg.items():
    out.append(f"/-- Generated table: {len(v)} signed bytes (offset {OFF}), little-endian. -/\ndef {k} : ℕ :=\n  0x{enc(v,True):x}\n")
open("tables2.inc","w").write("\n".join(out))
