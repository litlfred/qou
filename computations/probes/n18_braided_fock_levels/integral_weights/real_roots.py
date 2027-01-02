import sys; sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__file__),'..'))
from w import *
from sympy.polys.matrices import DomainMatrix
import sympy as sp
for n in [1,3,5,7]:
    A,B=AB(n,sp.Rational(2),t,0)
    keys=sorted({kk for v in A+B for kk in v}); cols=[k for k in keys if k[0]==0]
    rows=[[sp.together(v.get(kk,0)) for kk in cols] for v in A+B]
    dm=DomainMatrix.from_list_sympy(n+1,n+1,rows); d=sp.factor(dm.domain.to_sympy(dm.det()))
    num,den=sp.fraction(sp.together(d))
    rts=[]
    for f,m in sp.factor_list(num)[1]:
        for r in sp.Poly(f,t).intervals(eps=sp.Rational(1,10**6)):
            lo,hi=r[0]
            if hi>0: rts.append((float(lo),sp.degree(f,t)))
    print(n,'positive real roots (t, factor degree):',sorted(rts),flush=True)
