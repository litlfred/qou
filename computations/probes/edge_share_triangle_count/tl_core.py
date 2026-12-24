import sys, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
from itertools import combinations
sys.path.insert(0,str(Path(__file__).parent))
from common import *
set_compute_dps(30)
delta=q+1/q
def compose(d1,d2,n):
    # matchings on 2n pts: 0..n-1 top, n..2n-1 bottom. stack d2 below d1.
    # nodes: d1 top (t0..), middle m (d1 bottom = d2 top), d2 bottom
    par={}
    def f(x):
        while par.get(x,x)!=x:
            par[x]=par.get(par[x],par[x]); x=par[x]
        return x
    def u(a,b):
        ra,rb=f(a),f(b)
        if ra!=rb: par[ra]=rb
    def nm(layer,p): # layer 0: d1 pts, 1: d2 pts; d1 bottom p>=n == d2 top p-n
        if layer==0: return ('T',p) if p<n else ('M',p-n)
        return ('M',p) if p<n else ('B',p-n)
    for p in range(2*n):
        u(nm(0,p),nm(0,d1[p])); u(nm(1,p),nm(1,d2[p]))
    comps=set()
    for p in range(n):
        comps.add(f(('T',p))); comps.add(f(('B',p)))
    allm={f(('M',p)) for p in range(n)}
    loops=len(allm-comps)
    # new matching: endpoints T,B connected via comps
    ends={}
    for p in range(n):
        ends.setdefault(f(('T',p)),[]).append(p)
        ends.setdefault(f(('B',p)),[]).append(p+n)
    res=[None]*(2*n)
    for v in ends.values():
        a,b=v; res[a]=b; res[b]=a
    return tuple(res),loops
def ident(n): return tuple([p+n for p in range(n)]+[p for p in range(n)])
def eg(n,i):
    r=list(ident(n))
    r[i]=i+1; r[i+1]=i; r[n+i]=n+i+1; r[n+i+1]=n+i
    return tuple(r)
cache={}
def rmul_e(d,i,n):
    k=(d,i,n)
    if k not in cache: cache[k]=compose(d,eg(n,i),n)
    return cache[k]
def apply_sig(vec,i,n,inv):
    c=(1/q) if inv else q
    out={}
    for d,a in vec.items():
        out[d]=out.get(d,0)+c*a
        d2,l=rmul_e(d,i,n)
        out[d2]=out.get(d2,0)-a*delta**l
    return out
def tau(vec,n):
    s=mp.mpf(0)
    for d,a in vec.items():
        # closure loops: connect top p with bottom p
        par={}
        def f(x):
            while par.get(x,x)!=x:
                par[x]=par.get(par[x],par[x]); x=par[x]
            return x
        for p in range(2*n):
            ra,rb=f(p),f(d[p])
            if ra!=rb: par[ra]=rb
        for p in range(n):
            ra,rb=f(p),f(p+n)
            if ra!=rb: par[ra]=rb
        L=len({f(p) for p in range(2*n)})
        s+=a*delta**(L-n)
    return s
def letter(vec,i,k,n):
    # C(i,k)= s_{k-1}..s_{i+1} s_i s_{i+1}^-1..s_{k-1}^-1 applied left to right
    for j in range(k-1,i,-1): vec=apply_sig(vec,j,n,False)
    vec=apply_sig(vec,i,n,False)
    for j in range(i+1,k): vec=apply_sig(vec,j,n,True)
    return vec
def run(letters,n):
    vec={ident(n):mp.mpf(1)}
    for (i,k) in letters: vec=letter(vec,i,k,n)
    return tau(vec,n)
