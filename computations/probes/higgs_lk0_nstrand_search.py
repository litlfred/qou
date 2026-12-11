# Higgs candidate search on N strands (S4, 2026-12-04; gap map §7c). Exact sympy, no floats.
# Usage: python3 -I computations/probes/higgs_lk0_nstrand_search.py N MAXLEN
import itertools, sympy as sp, sys
A=sp.symbols('A')
N=int(sys.argv[1]); MAXL=int(sys.argv[2])
def cyc(w):
    p=list(range(N))
    for (i,e) in w: p[i],p[i+1]=p[i+1],p[i]
    sigma={p[k]:k for k in range(N)}
    lab={};k=0
    for s in range(N):
        if s in lab: continue
        x=s
        while x not in lab: lab[x]=k; x=sigma[x]
        k+=1
    return k,lab
def linksum(w,lab):
    p=list(range(N)); t=0
    for (i,e) in w:
        a,b=p[i],p[i+1]
        if lab[a]!=lab[b]: t+=e
        p[i],p[i+1]=b,a
    return t
def bracket(w):
    k=len(w); node=lambda j,i:j*N+i; tot=0
    for st in itertools.product((0,1),repeat=k):
        par=list(range(N*(k+1)))
        def f(x):
            while par[x]!=x: par[x]=par[par[x]]; x=par[x]
            return x
        def u(a,b): par[f(a)]=f(b)
        wt=1
        for j,(i,e) in enumerate(w):
            for m in range(N):
                if m not in (i,i+1): u(node(j,m),node(j+1,m))
            a,b,c,d=node(j,i),node(j,i+1),node(j+1,i),node(j+1,i+1)
            if st[j]==0: u(a,c);u(b,d); wt*=A**e
            else: u(a,b);u(c,d); wt*=A**(-e)
        for m in range(N): u(node(k,m),node(0,m))
        loops=len({f(x) for x in range(N*(k+1))})
        tot+=wt*(-A**2-A**-2)**(loops-1)
    return sp.expand(tot)
letters=[(i,e) for i in range(N-1) for e in (1,-1)]
seen=set(); out=[]
for L in range(N-1,MAXL+1):
    for w in itertools.product(letters,repeat=L):
        if any(w[k][0]==w[k+1][0] and w[k][1]==-w[k+1][1] for k in range(L-1)): continue
        if any(w[k][0]==w[k+1][0]+0 and False for k in range(L-1)): pass
        if len({i for i,_ in w})!=N-1: continue   # all generators used -> connected braid diagram
        c,lab=cyc(w)
        if c!=2 or linksum(w,lab)!=0: continue
        wr=sum(e for _,e in w)
        J=sp.expand((-A**3)**(-wr)*bracket(w))
        key=str(J)
        if key in seen: continue
        seen.add(key)
        sym = sp.expand(J-J.subs(A,1/A))==0
        print(L,w,J,'SYMMETRIC' if sym else 'chiral',flush=True)
