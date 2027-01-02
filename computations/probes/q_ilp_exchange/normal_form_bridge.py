# does the Hecke normal form of the word contain the bridge letter? regular representation of H_6 at q=1.11
import sys,itertools,collections
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from inserted_crossings import *
q=fmpq(111,100); h=q-1/q
def rmul(x,i,e):
    y=collections.defaultdict(fmpq)
    for w,c in x.items():
        v=list(w); v[i],v[i+1]=v[i+1],v[i]; v=tuple(v)
        up=w[i]<w[i+1]
        y[v]+=c
        if up:
            if e<0: y[w]-=h*c
        elif e>0: y[w]+=h*c
    return {a:b for a,b in y.items() if b!=0}
def nf(w):
    x={tuple(range(6)):fmpq(1)}
    for i,e in w: x=rmul(x,i,e)
    return x
inpar=lambda w:set(w[:3])=={0,1,2}
cores=[nf(tuple((A*2)[a:a+6]+(B*2)[b:b+6])) for a in range(2) for b in range(2)]
c=collections.Counter()
for k in (0,1,2):
    for p in words(k):
        w=sum(p,()); x=nf(w); br=not all(inpar(u) for u in x)
        c[len(w)-12,ctype(perm(w)),sum(e for _,e in w),'joining letter' if br else 'the two cores' if x in cores else 'OTHER']+=1
for a in sorted(c,key=str): print(a,c[a])
# the word with 20 crossings that factors into two pieces that are not nucleons
g=((2,1),(1,1),(3,1),(2,1)); gi=tuple((i,-e) for i,e in reversed(g)); a=((0,1),(1,-1)); b=((3,1),(4,-1))
stray=((0,1),)+g+((1,-1),)+gi+a*2+b*3
print(len(stray),'factors:',nf(stray)==nf(((0,1),)+a*2+((3,-1),)+b*3),'exchange',ctype(perm(stray)),
  'rows pass at',[r for r in (101,111,120) if min(Rep(fmpq(r,100)).chars((stray,)))>=0])
