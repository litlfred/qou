# Cross-check: the coset recursion Sym b k equals sum_w q^{l(w)} T_w in H_{k+1}(q).
from fractions import Fraction as F
import sys
from itertools import permutations
q=F(sys.argv[1]); h=q-1/q
def length(w): return sum(1 for i in range(len(w)) for j in range(i+1,len(w)) if w[i]>w[j])
def rmul_s(elt,s,n):  # elt: dict perm->coef, right-multiply by T_s
    out={}
    for w,c in elt.items():
        ws=list(w); ws[s],ws[s+1]=ws[s+1],ws[s]; ws=tuple(ws)
        if length(ws)>length(w): out[ws]=out.get(ws,0)+c
        else:
            out[ws]=out.get(ws,0)+c; out[w]=out.get(w,0)+h*c
    return out
def mul(x,y,n):  # y expanded via reduced words
    out={}
    for w,c in y.items():
        # reduced word of w via bubble sort
        word=[]; v=list(w)
        while True:
            for i in range(n-1):
                if v[i]>v[i+1]: v[i],v[i+1]=v[i+1],v[i]; word.append(i); break
            else: break
        z=dict(x)
        for s in reversed(word): z=rmul_s(z,s,n)
        for u,d in z.items(): out[u]=out.get(u,0)+c*d
    return out
def add(x,y):
    out=dict(x)
    for k,v in y.items(): out[k]=out.get(k,0)+v
    return out
def one(n): return {tuple(range(n)):1}
def asc(b,j,n):
    e=one(n)
    for t in range(j): e=rmul_s(e,b+t,n)
    return e
def Sym(b,k,n):
    if k==0: return one(n)
    C={}
    for j in range(k+1): C=add(C,{w:q**j*c for w,c in asc(b,j,n).items()})
    return mul(Sym(b+1,k-1,n),C,n)
for k in range(1,5):
    n=k+1; S=Sym(0,k,n)
    target={w:q**length(w) for w in permutations(range(n))}
    ok=all(S.get(w,0)-target.get(w,0)==0 for w in set(S)|set(target))
    print(f"k={k} (S_{n}): Sym 0 {k} == sum q^l(w) T_w : {ok}")
