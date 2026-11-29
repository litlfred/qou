"""Exact Laurent-polynomial characters of the two-row blocks of H_n via Temperley-Lieb
standard modules (sigma = q - E, sigma^{-1} = q^{-1} - E, E^2 = (q+q^{-1})E). Integer
coefficients only."""
from flint import fmpz_poly, fmpq
from functools import lru_cache
from itertools import product
class L:
    """q^{-s} * P(q)"""
    __slots__=("P","s")
    def __init__(s_,P,s=0): s_.P=P; s_.s=s
    def _al(a,b):
        if a.s==b.s: return a.P,b.P,a.s
        if a.s<b.s: return a.P*fmpz_poly([0]*(b.s-a.s)+[1]),b.P,b.s
        return a.P,b.P*fmpz_poly([0]*(a.s-b.s)+[1]),a.s
    def __add__(a,b):
        if not isinstance(b,L): b=L(fmpz_poly([b]))
        x,y,s=a._al(b); return L(x+y,s)
    __radd__=__add__
    def __neg__(a): return L(-a.P,a.s)
    def __sub__(a,b): return a+(-b)
    def __mul__(a,b):
        if not isinstance(b,L): b=L(fmpz_poly([b]))
        return L(a.P*b.P,a.s+b.s)
    __rmul__=__mul__
    def ev(a,q):  # exact rational evaluation
        v=fmpq(0)
        for i,c in enumerate(a.P.coeffs()): v+=int(c)*q**i
        return v/q**a.s
    def norm(a):
        cs=a.P.coeffs(); k=0
        while k<len(cs) and cs[k]==0: k+=1
        return (fmpz_poly(cs[k:]) if k<len(cs) else fmpz_poly([])), a.s-k
Q=L(fmpz_poly([0,1])); QI=L(fmpz_poly([1]),1); ONE=L(fmpz_poly([1]))
DELTA=Q+QI
def patterns(n,k):
    """noncrossing link patterns on n points with k arcs and no defect under an arc"""
    res=[]
    def rec(i,stack,pairs,defects_open):
        if i==n:
            if not stack and sum(1 for _ in pairs)==k: res.append(tuple(pairs))
            return
        # open an arc
        if not defects_open: pass
        rec_open = len([p for p in pairs])+len(stack) < k
        if rec_open: rec(i+1,stack+[i],pairs,defects_open)
        if stack: rec(i+1,stack[:-1],pairs+[(stack[-1],i)],defects_open)
        if not stack: rec(i+1,stack,pairs,True)   # defect
    rec(0,[],[],False)
    return [tuple(sorted(p)) for p in res]
def E_act(i,p):
    """E_i on pattern p (tuple of arcs). Returns (coeff_is_delta, newpattern) or None."""
    m={}
    for a,b in p: m[a]=b; m[b]=a
    if m.get(i)==i+1: return ("d",p)
    a=m.get(i); b=m.get(i+1)
    if a is None and b is None: return None
    arcs=[x for x in p if i not in x and i+1 not in x]
    if a is not None and b is not None: arcs+= [tuple(sorted((a,b)))]
    arcs.append((i,i+1))
    return ("1",tuple(sorted(arcs)))
def char(n,k,word):
    """word: list of (g,inv). chi_{(n-k,k)}(word) as Laurent L."""
    P=patterns(n,k); tot=L(fmpz_poly([]))
    for p0 in P:
        vec={p0:ONE}
        for g,inv in reversed(word):     # apply rightmost letter first (left module)
            nv={}
            sc=QI if inv else Q
            for p,c in vec.items():
                nv[p]=nv.get(p,L(fmpz_poly([])))+c*sc
                r=E_act(g,p)
                if r is None: continue
                kind,pp=r
                cc=c*DELTA if kind=="d" else c
                nv[pp]=nv.get(pp,L(fmpz_poly([])))-cc
            vec=nv
        tot=tot+vec.get(p0,L(fmpz_poly([])))
    return tot
