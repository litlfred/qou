import sympy as sp, sys, random
from itertools import product
q,t=sp.symbols('q t')
def qi(n,qq): return (qq**n-qq**(-n))/(qq-1/qq)
def E1(i,qq,tt): return (tt*qq**(1-i)-qq**(i-1)/tt)/(qq-1/qq)
def F1(i,qq): return qi(i+1,qq)
def K1(i,qq,tt): return tt*qq**(-2*i)
# tensor vectors: dict tuple->coef
def E_on(vec,qq,tt):
    out={}
    for w,c in vec.items():
        k=len(w)
        for p in range(k):
            if w[p]>=1:
                coef=c*E1(w[p],qq,tt)
                for r in range(p+1,k): coef*=K1(w[r],qq,tt)
                nw=w[:p]+(w[p]-1,)+w[p+1:]
                out[nw]=out.get(nw,0)+coef
    return out
def F_on(vec,qq,tt):
    out={}
    for w,c in vec.items():
        k=len(w)
        for p in range(k):
            coef=c*F1(w[p],qq)
            for r in range(p): coef/=K1(w[r],qq,tt)
            nw=w[:p]+(w[p]+1,)+w[p+1:]
            out[nw]=out.get(nw,0)+coef
    return out
def nullsp(vecs,qq,tt,depth,k):
    # vecs: list of tensor dicts (spanning set); find combos killed by E
    keys=sorted({kk for v in vecs for kk in E_on(v,qq,tt)} )
    imgs=[E_on(v,qq,tt) for v in vecs]
    M=sp.Matrix([[im.get(kk,0) for im in imgs] for kk in keys]) if keys else sp.zeros(0,len(vecs))
    ns=M.nullspace() if keys else [sp.eye(len(vecs))[:,i] for i in range(len(vecs))]
    res=[]
    for n_ in ns:
        v={}
        for c,vv in zip(n_,vecs):
            if c!=0:
                for kk,x in vv.items(): v[kk]=v.get(kk,0)+c*x
        res.append(v)
    return res
def hw2(j,qq,tt):
    vecs=[{(a,j-a):1} for a in range(j+1)]
    h=nullsp(vecs,qq,tt,j,2); assert len(h)==1; return h[0]
def AB(n,qq,tt,parity=0):
    A=[];B=[]
    xs={j:hw2(j,qq,tt) for j in range(n+1)}
    spanA=[];spanB=[]
    for j in range(n+1):
        if j%2!=parity: continue
        x=xs[j]; Fx=[x]
        for k in range(n-j): Fx.append(F_on(Fx[-1],qq,tt))
        for k in range(n-j+1):
            l=n-j-k
            spanA.append({w+(l,):c for w,c in Fx[k].items()})
            spanB.append({(l,)+w:c for w,c in Fx[k].items()})
    return nullsp(spanA,qq,tt,n,3), nullsp(spanB,qq,tt,n,3)
def rank(n,qq,tt,parity=0):
    A,B=AB(n,qq,tt,parity)
    keys=sorted({kk for v in A+B for kk in v})
    M=sp.Matrix([[v.get(kk,0) for kk in keys] for v in A+B])
    return len(A),len(B),M.rank()
if __name__=='__main__':
    for n in range(int(sys.argv[1])):
        print(n, rank(n,sp.Rational(2),sp.Rational(5)), rank(n,sp.Rational(2),sp.Rational(5),1), flush=True)
