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
core=nf(sum(next(words(0)),()))
c=collections.Counter()
seen={}
for k in (0,1,2):
    for p in words(k):
        w=sum(p,()); key=tuple(w)
        if key in seen: continue
        seen[key]=1; x=nf(w); t=ctype(perm(w)); br=not all(inpar(u) for u in x)
        if k==2 and t==() and sum(e for _,e in w)==0 and c[(k,t,0,br)]<3: print(' ex',br,w)
        c[(k,t,sum(e for _,e in w),br)]+=1
for a in sorted(c,key=str): print(a,c[a])
