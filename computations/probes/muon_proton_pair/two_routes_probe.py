"""Muon-proton pair in the Hecke algebra H_6: normal-form route against block (spectral) route. Exact."""
import sympy as sp, itertools, random
from functools import lru_cache
from fractions import Fraction as Fr
MU=[(0,1)]*4+[(1,-1)]; PR=[(0,1),(1,-1)]*3
ONE6=tuple(range(6))
def shift(w,k): return [(i+k,e) for i,e in w]
def turn(a,b):      # full turn of cluster a round cluster b: (block crossing)(block crossing)
    def X(a,b): return [(i+j,1) for j in range(b) for i in range(a-1,-1,-1)]
    return X(a,b)+X(b,a)
def mulgen(x,i,e,h):  # x * s_i^{e}; s^2 = h s + 1, s^-1 = s - h
    r={}
    for w,c in x.items():
        v=list(w); v[i],v[i+1]=v[i+1],v[i]; v=tuple(v)
        up=w[i]<w[i+1]
        r[v]=r.get(v,0)+c
        if up and e<0: r[w]=r.get(w,0)-h*c
        if (not up) and e>0: r[w]=r.get(w,0)+h*c
    return r
def word(ws,h):
    x={ONE6:Fr(1)}
    for i,e in ws: x=mulgen(x,i,e,h)
    return x
def trace(x,h,z):
    # Markov trace: w = w' s_{m-1}...s_k with w' in S_{m-1}
    t=Fr(0); x=dict(x)
    for m in range(6,1,-1):
        y={}
        for w,c in x.items():
            k=w.index(m-1)
            if k==m-1: y[w]=y.get(w,0)+c; continue
            # w = w' s_{m-2} ... s_k ; remove the largest generator, then multiply the rest
            lst=list(w); lst.pop(k); base=tuple(lst[:m-1]+[m-1]+list(range(m,6)))
            e={base:c*z}
            for i in range(m-3,k-1,-1): e=mulgen(e,i,1,h)
            for a,b in e.items(): y[a]=y.get(a,0)+b
        x=y
    assert set(x)<={ONE6}; return x.get(ONE6,Fr(0))
def qi(n,q): return sum(q**(n-1-2*i) for i in range(n))
def blocks(w,q):    # traces of a 3-strand word on spin 3/2 (1-dim) and spin 1/2 (2-dim)
    a=Fr(1)
    for _,e in w: a*=q**e
    g=[sp.Matrix([[sp.Rational(-1)/sp.Rational(q.numerator,q.denominator),1],[0,sp.Rational(q.numerator,q.denominator)]]),
       sp.Matrix([[sp.Rational(q.numerator,q.denominator),0],[1,sp.Rational(-1)/sp.Rational(q.numerator,q.denominator)]])]
    assert g[0]*g[1]*g[0]==g[1]*g[0]*g[1]
    m=sp.eye(2)
    for i,e in w: m=m*(g[i] if e>0 else g[i].inv())
    t=sp.Rational(m.trace()); return {3:a,1:Fr(int(t.p),int(t.q))}
def spectral(w1,w2,q,turns=1):   # label = 2*spin; going round = q^(2(C(J)-C(j)-C(j')))
    a,b=blocks(w1,q),blocks(w2,q); t=Fr(0)
    for j in a:
        for k in b:
            for J in range(abs(j-k),j+k+1,2):
                e=(J*(J+2)-j*(j+2)-k*(k+2)); assert e%2==0
                t+=a[j]*b[k]*qi(J+1,q)*q**(turns*e//2)
    return t/qi(2,q)**6
def normalform(ws,q,framing):
    h=q-1/q; z=q*q/qi(2,q); return trace(word(ws,h),h,z)*q**framing
if __name__=="__main__":
    mu,p=MU,shift(PR,3)
    for q in (Fr(2),Fr(3,2),Fr(5,7)):
        tm,tp=normalform(mu,q,0),normalform(p,q,0)
        assert normalform(mu+p,q,0)==tm*tp                         # 1
        for e in(1,-1):
            zz=normalform([(2,e)],q,0); assert normalform(mu+p+[(2,e)],q,0)==zz*tm*tp   # 2
        A=normalform(mu+p+turn(3,3),q,-9); B=spectral(MU,PR,q)
        print("q",q,"rewriting = blocks:",A==B,"B =",float(A/(tm*tp)))
    # other words, and order independence of the reduction is T_w uniqueness; random commuted spellings:
    q=Fr(2); base=normalform(mu+p+turn(3,3),q,-9)
    print("turn first:",normalform(turn(3,3)+mu+p,q,-9)==base,"turn between:",normalform(mu+turn(3,3)+p,q,-9)==base)
    # series in x = log q
    x=sp.symbols('x')
    def ser(w1,w2,turns=1,N=5):
        Q=sp.symbols('Q',positive=True)
        g=[sp.Matrix([[-1/Q,1],[0,Q]]),sp.Matrix([[Q,0],[1,-1/Q]])]
        def bl(w):
            m=sp.eye(2)
            for i,e in w: m=(m*(g[i] if e>0 else g[i].inv())).applyfunc(sp.expand)
            return {3:Q**sum(e for _,e in w),1:sp.expand(m.trace())}
        def q_(n): return sum(Q**(n-1-2*i) for i in range(n))
        a,b=bl(w1),bl(w2)
        num=sum(a[j]*b[k]*q_(J+1)*Q**(turns*(J*(J+2)-j*(j+2)-k*(k+2))//2) for j in a for k in b for J in range(abs(j-k),j+k+1,2))
        den=sum(a[j]*b[k]*q_(j+1)*q_(k+1) for j in a for k in b)
        f=lambda e:sp.series(sp.expand(e).subs(Q,sp.exp(x)),x,0,N).removeO()
        return sp.expand(sp.series(f(num)/f(den),x,0,N).removeO())
    EL=[(0,1),(1,1),(0,1)]; TA=[(0,1)]*6+[(1,-1)]; ID=[]
    for n,w in(("muon",MU),("electron",EL),("tau",TA),("no word",ID)): print(n,"+ proton:",ser(w,PR))
    print("no word + no word:",ser(ID,ID)); print("muon+proton, turn reversed:",ser(MU,PR,-1))
