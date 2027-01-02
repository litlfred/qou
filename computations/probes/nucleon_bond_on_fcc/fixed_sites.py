"""Parts 1 and 2 of PREREGISTRATION_2_spin_motion.md: fixed sites. Run: python3 fixed_sites.py <path-to-qou>"""
import sys, itertools, numpy as np
from bond_e_on_fcc import *
sys.path.insert(0,'.')
R=sys.argv[1]
for p in("computations","computations/substrate","tools/qou-substrate/python"): sys.path.insert(0,f"{R}/{p}")
import _path_bridge, mpmath as mp, tetrahedral_3d_simplicial_binding as TT
def colour(n,E):
    c=[None]*n;c[0]=0;todo=[0];ad=[[] for _ in range(n)]
    for i,j in E: ad[i].append(j);ad[j].append(i)
    while todo:
        x=todo.pop()
        for y in ad[x]:
            if c[y] is None: c[y]=1-c[x];todo.append(y)
            elif c[y]==c[x]: return None
    return abs(n-2*sum(c))
print("1. isospin alone, every connected contact graph on FCC")
cl={canon([(0,0,0)])}
for A in range(2,8):
    cl={canon(list(P)+[q]) for P in cl for p in P for d in D for q in [tuple(a+b for a,b in zip(p,d))] if q not in P}; G={}
    for P in cl: E=edges(P); G.setdefault(wl(A,E),(E,P))
    from collections import Counter
    c=Counter(); worst=[]
    for E,P in G.values():
        T=spectrum_T(A,E)[2]; k=colour(A,E); ad={(i,j) for e in E for i,j in(e,e[::-1])}
        tri=any((i,j) in ad and (j,l) in ad and (i,l) in ad for i,j,l in itertools.combinations(range(A),3))
        kind=("balanced two-colour" if k<=1 else "unbalanced two-colour") if k is not None else ("triangle" if tri else "odd cycle, no triangle")
        fail=T>Fr(A%2,2); c[kind,fail]+=1
        if k is not None and T!=Fr(k,2): worst.append((A,E,T))
    print(f"A={A}:",{f"{a}, {'FAILS' if b else 'lowest wins'}":n for (a,b),n in sorted(c.items())},"Lieb-Mattis violated:",len(worst))
# four nucleon states: 0..3 = (isospin bit)*2 + spin bit
class Op4:
    def __init__(s,n,E,ns,nt,r10,r01):   # ns spins up, nt protons
        a=np.array(sector(n,ns),dtype=np.int64);b=np.array(sector(n,nt),dtype=np.int64); s.sh=(len(b),len(a)); s.E=[]; s.c=(r10,r01)
        def perm(st,i,j):
            m=((st>>i)^(st>>j))&1; t=st^(m<<i)^(m<<j); o=np.argsort(st); return o[np.searchsorted(st[o],t)]
        for i,j in E: s.E.append((perm(b,i,j),perm(a,i,j)))
    def __call__(s,v):
        v=v.reshape(s.sh); r=np.zeros_like(v); x,y=s.c
        for pt,ps in s.E:
            t=v[pt]; u=v[:,ps]; tu=t[:,ps]          # (1-Pt)(1+Ps)/4 and (1+Pt)(1-Ps)/4
            r+=x*(v-t+u-tu)/4+y*(v+t-u-tu)/4
        return r.ravel()
def lan(S,N,it=90,seed=2):
    rng=np.random.default_rng(seed); v=rng.standard_normal(N); v/=np.linalg.norm(v); Q=[v];a=[];b=[]
    for k in range(min(it,N)):
        u=S(Q[-1]); a.append(u@Q[-1]); u=u-a[-1]*Q[-1]-(b[-1]*Q[-2] if b else 0)
        for _ in(0,1):
            for q in Q: u-=(q@u)*q
        nb=np.linalg.norm(u)
        if nb<1e-9: break
        b.append(nb);Q.append(u/nb)
    m=len(a);return float(np.linalg.eigvalsh(np.diag(a)+np.diag(b[:m-1],1)+np.diag(b[:m-1],-1))[-1])
from math import comb
pts=[tuple(int(c) for c in x) for x in TT.build_fcc_shell_ordering(12)]
for name,(x,y),amax in(("B2",(1,0),7),("B3",(1,1),10),("B4",(1,.736),10)):
    print(f"\n2. {name}, code's site order (pairs bonded)"); prev=0
    for A in range(2,amax+1):
        E=edges(pts[:A]); f=lambda ns,nt:lan(Op4(A,E,ns,nt,x,y),comb(A,ns)*comb(A,nt)); h=A//2; e=f(h,h)
        S=T=Fr(A%2,2)
        if A<=8:
            z=h
            while z>0 and abs(f(z-1,h)-e)<1e-6: z-=1
            S=Fr(A-2*z,2); z=h
            while z>0 and abs(f(h,z-1)-e)<1e-6: z-=1
            T=Fr(A-2*z,2)
        else: S=T='-'
        print(f"A={A}: contacts {len(E)} bonded {e:.4f} per contact {e/len(E):.3f} step {e-prev:.4f} largest S={S} largest T={T}",flush=True); prev=e
