"""Exact Markov trace on H_n(q) in the permutation basis, with T_i^2 = h T_i + 1 and tr T_i = z.
No data and no fitted number. Used by linked_bodies.py (bean qou-zf5a)."""
import functools

import sympy as S
h,z=S.symbols('h z')
def mulr(x,i):   # x * T_i  (i from 0), perm w as tuple (one-line), w s_i swaps positions
    r={}
    for w,c in x.items():
        v=list(w); v[i],v[i+1]=v[i+1],v[i]; v=tuple(v)
        r[v]=r.get(v,0)+c
        if w[i]>w[i+1]: r[w]=r.get(w,0)+h*c
    return {k:S.expand(c) for k,c in r.items() if S.expand(c)!=0}
def inv(x,i):
    a=mulr(x,i); 
    for w,c in x.items(): a[w]=S.expand(a.get(w,0)-h*c)
    return {k:c for k,c in a.items() if c!=0}
def word(n,ws,x=None):
    x=x or {tuple(range(n)):S.Integer(1)}
    for s in ws: x=mulr(x,s-1) if s>0 else inv(x,-s-1)
    return x
@functools.lru_cache(None)
def trw(w):
    n=len(w)
    if n==1: return S.Integer(1)
    if w[-1]==n-1: return trw(w[:-1])
    # w = u * (s_{n-1} s_{n-2} ... s_{k}) with u fixing last; T_w=T_u T_{n-1}..T_k ; tr = z tr(T_u T_{n-2}..T_k)
    k=w.index(n-1); u=w[:k]+w[k+1:]+(n-1,)
    x={u[:-1]:S.Integer(1)}
    # moving: w = u s_{n-1}...s_{k+1} (1-based) ; after removal T_{n-2}..T_{k+1}
    for i in range(n-3,k-1,-1): x=mulr(x,i)
    return S.expand(z*sum(c*trw(v) for v,c in x.items()))
def tr(x): return S.expand(sum(c*trw(w) for w,c in x.items()))
