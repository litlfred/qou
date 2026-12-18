import sympy as sp
q=sp.symbols('q',positive=True); d=-(q+1/q)
# TL_3 diagram basis words: (), (0,), (1,), (0,1), (1,0)
def red(w):
    w=list(w); c=sp.Integer(1); ch=True
    while ch:
        ch=False
        for i in range(len(w)-1):
            if w[i]==w[i+1]: c*=d; del w[i]; ch=True; break
        if ch: continue
        for i in range(len(w)-2):
            if w[i]==w[i+2]!=w[i+1]: del w[i+1:i+3]; ch=True; break
    return tuple(w),c
def mul(x,y):
    r={}
    for a,ca in x.items():
        for b,cb in y.items():
            w,c=red(a+b); r[w]=sp.simplify(r.get(w,0)+ca*cb*c)
    return r
def add(x,y):
    r=dict(x)
    for k,v in y.items(): r[k]=r.get(k,0)+v
    return r
one={():sp.Integer(1)}
def sig(i,s): return {():q,(i,):1} if s>0 else {():1/q,(i,):1}
def word(w):
    M=one
    for i,s in w: M=mul(M,sig(i,s))
    return M
def check():
    s0,s1=sig(0,1),sig(1,1)
    a=mul(mul(s0,s1),s0); b=mul(mul(s1,s0),s1)
    print('braid ok:',all(sp.simplify(a.get(k,0)-b.get(k,0))==0 for k in set(a)|set(b)))
    i0=mul(sig(0,1),sig(0,-1)); print('inverse ok:',all(sp.simplify(i0.get(k,0)-(1 if k==() else 0))==0 for k in set(i0)|{()}))
check()
kappa=lambda x: sp.simplify(x.get((0,),0)+x.get((1,),0))   # per-cup functional: one-cup diagram coefficients
coef=lambda x,k: sp.simplify(x.get(k,0))
V=[(0,1),(1,-1)]
words={'e=s0s1s0':[(0,1),(1,1),(0,1)],'e=s1s0s1':[(1,1),(0,1),(1,1)],
 'mu=s0^4s1^-1':[(0,1)]*4+[(1,-1)],'mu conj by s1: s1 s0^4 s1^-2':[(1,1)]+[(0,1)]*4+[(1,-1),(1,-1)],
 'tau=s0^6s1^-1':[(0,1)]*6+[(1,-1)]}
for n,l in words.items():
    L=word(l); LV=word(l+V)
    print(n, ' kappa(l)=',sp.factor(kappa(L)),' kappa(lV)=',sp.factor(kappa(LV)),' ratio-1 q->1:',sp.limit(kappa(LV)/kappa(L)-1,q,1) if kappa(L)!=0 else 'kappa(l)=0')
    print('    diff/1-coef:', sp.factor(sp.simplify((kappa(LV)-kappa(L))/coef(L,()))) , ' q->1:',sp.limit((kappa(LV)-kappa(L))/coef(L,()),q,1))
