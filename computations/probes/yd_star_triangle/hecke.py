"""Exact Hecke algebra H_n(q) in the T_w basis (sigma_i = T_i, (s-q)(s+1/q)=0), with the
Ocneanu conditional expectation E: H_4 -> H_3. sympy exact, q symbolic. No floats."""
import sympy as sp
from itertools import permutations
q,z=sp.symbols('q z'); h=q-1/q
def mul_s(el,i,n):  # el * T_i, el: dict perm->coef (perm tuple, images)
    out={}
    for w,c in el.items():
        w2=list(w); w2[i],w2[i+1]=w2[i+1],w2[i]; w2=tuple(w2)   # w*s_i (right action on positions)
        if w[i]<w[i+1]:  # length increases
            out[w2]=out.get(w2,0)+c
        else:
            out[w]=out.get(w,0)+c*h; out[w2]=out.get(w2,0)+c
    return out
def mul_sinv(el,i,n):  # T_i^{-1}=T_i-h
    a=mul_s(el,i,n); out=dict(a)
    for w,c in el.items(): out[w]=out.get(w,0)-h*c
    return out
def clean(el): 
    o={}
    for w,c in el.items():
        c=sp.cancel(sp.together(c))
        if c!=0:o[w]=c
    return o
def one(n): return {tuple(range(n)):sp.Integer(1)}
def word(ops,n,el=None):
    el=one(n) if el is None else el
    for (i,e) in ops: el=clean(mul_s(el,i,n) if e>0 else mul_sinv(el,i,n))
    return el
def C(i,k,e=1):  # crossing of strand i around strand k (pure), e=+-1
    return [(j,1) for j in range(k-1,i,-1)]+[(i,e)]+[(j,-1) for j in range(i+1,k)]
def mul(a,b,n):  # a*b, expand b as words is awkward: use T_w words via reduced word
    out={}
    for w,c in b.items():
        t=a
        for s in redword(w): t=mul_s(t,s,n)
        for u,d in t.items(): out[u]=out.get(u,0)+c*d
    return clean(out)
def redword(w):
    w=list(w); r=[]
    while True:
        for i in range(len(w)-1):
            if w[i]>w[i+1]:
                w[i],w[i+1]=w[i+1],w[i]; r.append(i); break
        else: break
    return r[::-1]  # T_w = T_{r...}; verified in check()
def E(el,n):
    m=n-1; out={}
    for w,c in el.items():
        if w[m]==m: out[w]=out.get(w,0)+c; continue
        found=None
        for pa in permutations(range(m)):
            a=tuple(pa)+(m,)
            for pb in permutations(range(m)):
                b=tuple(pb)+(m,)
                ra,rb=redword(a),redword(b)
                if len(ra)+1+len(rb)!=len(redword(w)): continue
                el2=word([(s_,1) for s_ in ra]+[(m-1,1)]+[(s_,1) for s_ in rb],n)
                if el2=={w:sp.Integer(1)}: found=(ra,rb);break
            if found:break
        ra,rb=found
        ab=word([(s_,1) for s_ in ra+rb],n)
        for u,d in ab.items(): out[u]=out.get(u,0)+c*z*d
    return clean(out)
def check():
    n=4
    for _ in range(1):
        a=word([(0,1),(1,1),(0,1)],n); b=word([(1,1),(0,1),(1,1)],n)
        assert clean({k:a.get(k,0)-b.get(k,0) for k in set(a)|set(b)})=={}, "braid"
    x=word([(0,1),(0,-1)],n); assert x==one(n)
    for w in permutations(range(4)):
        el=word([(s,1) for s in redword(w)],4); assert el=={w:sp.Integer(1)}, (w,el)
check()
