"""Mark every quadratic step by whose strands meet. g multiplies h in the muon-proton steps only."""
import os, sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import two_routes_probe as T
from fractions import Fraction as Fr
from collections import Counter
side=lambda a:a<3
def step(x,i,e,h,g,cnt):
    r={}
    for w,c in x.items():
        v=list(w); v[i],v[i+1]=v[i+1],v[i]; v=tuple(v); up=w[i]<w[i+1]
        mixed=side(w[i])!=side(w[i+1]); k=h*g if mixed else h
        r[v]=r.get(v,0)+c
        if up!=(e>0):
            cnt['mixed' if mixed else 'own']+=1
            if k: r[w]=r.get(w,0)+(k*c if e>0 else -k*c)
    return {a:b for a,b in r.items() if b}
def run(ws,q,g):
    h=q-1/q; z=q*q/T.qi(2,q); x={T.ONE6:Fr(1)}; cnt=Counter()
    for i,e in ws: x=step(x,i,e,h,g,cnt)
    return x,T.trace(x,h,z),cnt
q=Fr(2); mu,p,M=T.MU,T.shift(T.PR,3),T.turn(3,3)
sep=run(mu+p,q,0)[1]
for n,w in(("turn last",mu+p+M),("turn first",M+mu+p),("turn between",mu+M+p)):
    for g in(0,1,Fr(1,2)):
        x,t,c=run(w,q,g); print(n,"g =",g,"trace/separate =",t/sep if g==0 else float(t/sep),"terms",len(x),dict(c))
x,_,c=run(mu+p+M,q,0); print("g=0: normal form equals the separate one:",x==run(mu+p,q,0)[0])
