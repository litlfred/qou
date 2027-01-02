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
# P1
n=2; v=apply_sig({ident(2):mp.mpf(1)},0,2,False); P1=abs(tau(v,2)-zD)
rows=[]
for A in range(3,9):
    comp=ev.complex_for_a(A)
    E=sorted({(min(u,v),max(u,v)) for u,v,_ in comp["edge_caps"]},key=lambda e:(e[1],e[0]))
    T=sorted({tuple(sorted(t[:3])) for t in comp["tri_caps"]})
    ne,nt=len(E),len(T)
    def words(rev):
        we=[]; wef=[]
        for k in range(A):
            ek=[e for e in E if e[1]==k]; fk=[(t[0],t[2]) for t in T if t[2]==k]
            we+=ek; wef+=ek+fk
        if rev: we=we[::-1]; wef=wef[::-1]
        return we,wef
    r={"A":A,"n_e":ne,"n_t":nt}
    for tag,rev in (("fwd",False),("rev",True)):
        we,wef=words(rev)
        te=run(we,A); tf=run(wef,A)
        R=mp.log(abs(tf))/mp.log(abs(te)) if abs(te)!=1 else None
        r[tag]=dict(t_e=mp.nstr(te,15),t_ef=mp.nstr(tf,15),R=None if R is None else mp.nstr(R,10),
                    rho=mp.nstr(tf/te,10),zD_nt=mp.nstr(zD**nt,10))
    r["c1"]=mp.nstr(mp.mpf(ne+nt)/ne,10); rows.append(r); print(r,flush=True)
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB
json.dump(_WB.stamp_staleness_metadata(q0_stamped(dict(P1_abs_err=mp.nstr(P1,5),rows=rows),"proton"), script_path=__file__, engine=None, q0_anchor="proton"),open(Path(__file__).parent/"face-word.witness.json","w"),indent=1)
print("P1",P1)
