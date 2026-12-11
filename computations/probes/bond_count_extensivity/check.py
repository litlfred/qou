"""Exact check: per-state average of a bond Hamiltonian sum_e X_e on the isospin-T
sector of (C^2)^{(x)A}, X_e = braid conjugate of the Jimbo R-matrix R_1, equals
|E| * [ (q-q^-1)/2 + (q+q^-1)/2 * C(lambda)/binom(A,2) ],  C = A^2/4 - A + T(T+1)."""
from fractions import Fraction as Fr
from itertools import combinations
import sys
def basis(A,m2):  # states with (#up - #down) = m2
    k=(A+m2)//2
    return [tuple(1 if i in s else 0 for i in range(A)) for s in combinations(range(A),k)]
def R(i,q,v,inv=False):  # apply Rcheck_i (strands i,i+1) to dict-vector v
    out={}
    d=q-1/q
    for b,c in v.items():
        a,bb=b[i],b[i+1]
        def add(s,x):
            out[s]=out.get(s,0)+x
        if a==bb: add(b,c*(q if not inv else 1/q)); continue
        sw=list(b); sw[i],sw[i+1]=bb,a; sw=tuple(sw)
        # on span(|ud>,|du>): [[0,1],[1,d]] in order (ud,du); inverse = R - d*Id
        if (a,bb)==(1,0):   # 'ud' basis index 0
            add(sw,c)                      # column 0 -> du
            if inv: add(b,-d*c)
        else:               # 'du' index 1
            add(sw,c); add(b,d*c)
            if inv: add(b,-d*c)
    return {k:x for k,x in out.items() if x!=0}
def X(i,j,q,v):  # conjugate of R_i placed on pair (i,j): (R_{j-1}..R_{i+1}) R_i (..)^{-1}
    for k in range(i+1,j): v=R(k,q,v,inv=True)  # apply inverse conjugator first (rightmost)
    # conjugator g = R_{j-1}...R_{i+1}? use g^{-1} = R_{i+1}^{-1}..R_{j-1}^{-1}; order irrelevant for conjugacy
    v=R(i,q,v)
    for k in reversed(range(i+1,j)): v=R(k,q,v)
    return v
def trace(A,m2,edges,q):
    t=Fr(0)
    for b in basis(A,m2):
        v={b:Fr(1)}
        for (i,j) in edges:
            w=X(i,j,q,v); t+=w.get(b,0)
    return t
def check(A,edges,q):
    """Exact comparison on every isospin sector of A strands."""
    ok=True
    for T2 in range(A%2,A+1,2):  # 2T
        f_hi=trace(A,T2,edges,q)-(trace(A,T2+2,edges,q) if T2+2<=A else 0)
        nb=len(basis(A,T2))-(len(basis(A,T2+2)) if T2+2<=A else 0)  # f^lambda
        T=Fr(T2,2); C=Fr(A*A,4)-A+T*(T+1)
        pred=len(edges)*((q-1/q)/2+(q+1/q)/2*C/Fr(A*(A-1),2))
        got=f_hi/nb
        print(f"A={A} T={T} |E|={len(edges)} avg={got} pred={pred} {'OK' if got==pred else 'FAIL'}")
        ok&=(got==pred)
    return ok
q=Fr(11,10)
allok=True
for A in range(2,9):
    path=[(i,i+1) for i in range(A-1)]
    ring=path+([(0,A-1)] if A>2 else [])
    star=[(0,j) for j in range(1,A)]
    allpairs=[(i,j) for i in range(A) for j in range(i+1,A)]  # decoy: full twist
    for name,E in [("path",path),("ring",ring),("star",star),("all-pairs decoy",allpairs)]:
        w=Fr(2*len(E),A*(A-1))
        print("#",name,"A*weight =",A*w); allok&=check(A,E,q)
print("ALL_OK" if allok else "SOME_FAIL"); sys.exit(0 if allok else 1)
