import sys
from itertools import product
class F:
    p=None
    __slots__=('v',)
    def __init__(s,v): s.v=v%F.p
    def _c(o): return o if isinstance(o,F) else F(o)
    def __add__(s,o): return F(s.v+F._c(o).v)
    __radd__=__add__
    def __sub__(s,o): return F(s.v-F._c(o).v)
    def __rsub__(s,o): return F(F._c(o).v-s.v)
    def __mul__(s,o): return F(s.v*F._c(o).v)
    __rmul__=__mul__
    def __truediv__(s,o): return F(s.v*pow(F._c(o).v,-1,F.p))
    def __rtruediv__(s,o): return F(F._c(o).v*pow(s.v,-1,F.p))
    def __pow__(s,e): return F(pow(s.v,e,F.p)) if e>=0 else F(pow(pow(s.v,-1,F.p),-e,F.p))
    def __neg__(s): return F(-s.v)
    def __eq__(s,o): return s.v==F._c(o).v
    def __ne__(s,o): return not s==o
    def __hash__(s): return s.v
def qi(n,qq): return (qq**n-qq**(-n))/(qq-1/qq)
def E1(i,qq,tt): return (tt*qq**(1-i)-qq**(i-1)/tt)/(qq-1/qq)
def K1(i,qq,tt): return tt*qq**(-2*i)
def E_on(vec,qq,tt):
    out={}
    for w,c in vec.items():
        for p in range(len(w)):
            if w[p]>=1:
                coef=c*E1(w[p],qq,tt)
                for r in range(p+1,len(w)): coef=coef*K1(w[r],qq,tt)
                nw=w[:p]+(w[p]-1,)+w[p+1:]
                out[nw]=out.get(nw,F(0))+coef
    return out
def F_on(vec,qq,tt):
    out={}
    for w,c in vec.items():
        for p in range(len(w)):
            coef=c*qi(w[p]+1,qq)
            for r in range(p): coef=coef/K1(w[r],qq,tt)
            nw=w[:p]+(w[p]+1,)+w[p+1:]
            out[nw]=out.get(nw,F(0))+coef
    return out
def rref_null(cols_vecs, keys):
    # matrix rows=keys, columns=vectors; return nullspace basis
    m=len(cols_vecs)
    M=[[cv.get(k,F(0)) for cv in cols_vecs] for k in keys]
    piv=[];r=0
    for c in range(m):
        pr=next((i for i in range(r,len(M)) if M[i][c].v),None)
        if pr is None: continue
        M[r],M[pr]=M[pr],M[r]
        inv=1/M[r][c]; M[r]=[x*inv for x in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][c].v:
                f=M[i][c]; M[i]=[a-f*b for a,b in zip(M[i],M[r])]
        piv.append(c); r+=1
    free=[c for c in range(m) if c not in piv]
    ns=[]
    for fc in free:
        v=[F(0)]*m; v[fc]=F(1)
        for i,pc in enumerate(piv): v[pc]=-M[i][fc]
        ns.append(v)
    return ns
def comb(vecs,coefs):
    out={}
    for c,v in zip(coefs,vecs):
        if c.v:
            for k,x in v.items(): out[k]=out.get(k,F(0))+c*x
    return out
def hwspace(vecs,qq,tt):
    imgs=[E_on(v,qq,tt) for v in vecs]
    keys=sorted({k for im in imgs for k in im})
    return [comb(vecs,n) for n in rref_null(imgs,keys)]
def rank(vecs):
    keys=sorted({k for v in vecs for k in v})
    return len(vecs)-len(rref_null(vecs,keys))
def AB(n,qq,tt,parity=0):
    spanA=[];spanB=[]
    for j in range(parity,n+1,2):
        x=hwspace([{(a,j-a):F(1)} for a in range(j+1)],qq,tt); assert len(x)==1; x=x[0]
        Fx=[x]
        for k in range(n-j): Fx.append(F_on(Fx[-1],qq,tt))
        for k in range(n-j+1):
            l=n-j-k
            spanA.append({w+(l,):c for w,c in Fx[k].items()})
            spanB.append({(l,)+w:c for w,c in Fx[k].items()})
    return hwspace(spanA,qq,tt),hwspace(spanB,qq,tt)
def deficit(n,qq,tt):
    A,B=AB(n,qq,tt,0)
    return len(A),len(B),(n+1)-rank(A+B)
