from w import *
import sys
from sympy.polys.matrices import DomainMatrix
mode=sys.argv[1]
for n in [1,3,5,7]:
    qq = sp.Rational(2) if mode=='t' else q
    tt = t if mode=='t' else sp.Rational(5)
    A,B=AB(n,qq,tt,0)
    keys=sorted({kk for v in A+B for kk in v})
    cols=[k for k in keys if k[0]==0]
    rows=[[sp.together(v.get(kk,0)) for kk in cols] for v in A+B]
    dm=DomainMatrix.from_list_sympy(n+1,n+1,rows)
    d=dm.charpoly if False else dm.det()
    print(n,sp.factor(dm.domain.to_sympy(d)),flush=True)
