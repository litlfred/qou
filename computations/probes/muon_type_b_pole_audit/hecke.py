import sympy as sp
q=sp.symbols('q',positive=True)
h=q-1/q
N=4
def smul(p,i):  # right multiply permutation by s_i (swap positions i,i+1 in one-line notation)
    p=list(p); p[i],p[i+1]=p[i+1],p[i]; return tuple(p)
def length(p): return sum(1 for a in range(len(p)) for b in range(a+1,len(p)) if p[a]>p[b])
def mul_T(x,i):
    out={}
    for w,c in x.items():
        ws=smul(w,i)
        if length(ws)>length(w):
            out[ws]=out.get(ws,0)+c
        else:
            out[ws]=out.get(ws,0)+c
            out[w]=out.get(w,0)+h*c
    return {k:sp.expand(v) for k,v in out.items() if sp.expand(v)!=0}
def one(): return {tuple(range(N)):sp.Integer(1)}
def add(a,b,s=1):
    o=dict(a)
    for k,v in b.items(): o[k]=sp.expand(o.get(k,0)+s*v)
    return {k:v for k,v in o.items() if v!=0}
def scal(c,a): return {k:sp.expand(c*v) for k,v in a.items()}
def reduced_word(p):
    p=list(p); word=[]
    # bubble sort to identity; record s_i applied on right
    changed=True
    while changed:
        changed=False
        for i in range(len(p)-1):
            if p[i]>p[i+1]:
                p[i],p[i+1]=p[i+1],p[i]; word.append(i); changed=True
    return word[::-1]  # w = s_{word[0]} ... 
def T(p):
    x=one()
    for i in reduced_word(p): x=mul_T(x,i)
    return x
def mul(a,b):
    out={}
    for w,c in b.items():
        x=a
        for i in reduced_word(w): x=mul_T(x,i)
        out=add(out,scal(c,x))
    return out
def gen(i,inv=False):
    x=mul_T(one(),i)
    return add(x,scal(-h,one())) if inv else x
def word(ws):
    x=one()
    for (i,e) in ws:
        x=mul(x,gen(i,e<0)) if True else x
    return x
z=sp.symbols('z')
# Ocneanu trace via recursion: tr on H_n, tr(a T_{n-1} b) = z tr(ab) for a,b in H_{n-1}
from functools import lru_cache
@lru_cache(None)
def trT(p):
    n=len(p)
    # find largest strand that is fixed? reduce: if p fixes last position (p[n-1]==n-1) recurse in H_{n-1}
    m=max(i for i in range(n) if True)
    # find k = highest index with p not fixing everything above
    top=n-1
    while top>0 and p[top]==top: top-=1
    if top==0: return sp.Integer(1)
    # w in S_{top+1}; write T_w = T_u T_{top-1} T_v with u,v in S_top: use expansion: find a reduced word containing s_{top-1} exactly once
    wd=reduced_word(p)
    idx=[j for j,i in enumerate(wd) if i==top-1]
    assert len(idx)==1, (p,wd)
    j=idx[0]
    a=one()
    for i in wd[:j]: a=mul_T(a,i)
    b=one()
    for i in wd[j+1:]: b=mul_T(b,i)
    ab=mul(a,b)
    return sp.expand(z*sum(c*trT(w) for w,c in ab.items()))
def tr(x): return sp.simplify(sum(c*trT(w) for w,c in x.items()))
