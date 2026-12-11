"""Exact two-row (convention D) Hecke trace and multi-level reading-3 characters over Q(q).
Seminormal form, (sigma-q)(sigma+q^-1)=0, diag q^d/[d], off-diagonal product 1-1/[d]^2
(non-symmetric gauge b=1; diagonal entries W_TT are gauge-invariant)."""
import sys, itertools
from sympy import QQ, symbols, factor, simplify, Rational
from sympy.polys.fields import field
K, q = field("q", QQ)
qi = 1/q
h = q - qi
def qint(d):
    s = K(0)
    for k in range(abs(d)):
        s += q**(abs(d)-1-2*k)
    return s if d>=0 else -s
def syts(n, r):
    out=[]
    def rec(cur,c0,c1):
        if len(cur)==n: out.append(tuple(cur)); return
        if c0<n-r: rec(cur+[0],c0+1,c1)
        if c1<r and c1<c0: rec(cur+[1],c0,c1+1)
    rec([],0,0); return out
def contents(t):
    c0=c1=0; ct=[]
    for row in t:
        if row==0: ct.append(c0); c0+=1
        else: ct.append(c1-1); c1+=1
    return ct
def y(m,r):  # [lambda1-lambda2+1]/[2]^m
    return qint(m-2*r+1)/qint(2)**m
class Rep:
    def __init__(self,n):
        self.n=n; self.blocks=[]
        for r in range(n//2+1):
            T=syts(n,r); idx={t:i for i,t in enumerate(T)}; C=[contents(t) for t in T]
            gens=[]
            for g in range(n-1):
                act={}  # i -> list of (j, coeff): sigma e_i = sum coeff e_j
                for i,t in enumerate(T):
                    d=C[i][g+1]-C[i][g]
                    if d==1: act[i]=[(i,q)]
                    elif d==-1: act[i]=[(i,-qi)]
                    else:
                        s=list(t); s[g],s[g+1]=s[g+1],s[g]; j=idx[tuple(s)]
                        dq=qint(d)
                        diag=q**d/dq if d>0 else q**d/dq
                        off = 1 if i<j else (1-1/dq**2)
                        act[i]=[(i,diag),(j,off)]
                gens.append(act)
            self.blocks.append((r,T,gens))
    def apply(self,gens,letter,v):
        kind,g,c=letter  # element: c0*1 + c1*sigma_g ; letter=(coef1, g, coefsigma)
        out={}
        a,b=letter[0],letter[2]
        for i,x in v.items():
            if a!=0: out[i]=out.get(i,K(0))+a*x
            for j,cc in gens[g][i]:
                out[j]=out.get(j,K(0))+b*cc*x
        return {k:val for k,val in out.items() if val!=0}
    def evaluate(self,word):
        """word: list of (alpha, g, beta) meaning alpha*1+beta*sigma_g, multiplied left to right.
        Matrix of product W = l1 l2 ... lk acting on column vectors: W e_t = l1(l2(...lk e_t)).
        Returns tr and level chars chi[m][r]."""
        n=self.n
        ws={m:[K(0)]*(m//2+1) for m in range(1,n+1)}
        for (r,T,gens) in self.blocks:
            yl=y(n,r)
            for t0 in range(len(T)):
                v={t0:K(1)}
                for lt in reversed(word): v=self.apply(gens,lt,v)
                wtt=v.get(t0,K(0))
                if wtt==0: continue
                t=T[t0]
                for m in range(1,n+1):
                    rm=sum(t[:m]); ws[m][rm]+=yl*wtt
        chi={m:[ws[m][r]/y(m,r) for r in range(m//2+1)] for m in ws}
        return ws[1][0], chi
P=lambda g:(K(0),g,K(1)); I=lambda g:(-h,g,K(1)); HALF=lambda g:(-h/2,g,K(1)); E=lambda g:(q,g,K(-1))
def V(s): return [P(s),I(s+1)]
