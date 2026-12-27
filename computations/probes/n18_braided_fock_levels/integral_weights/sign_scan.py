import sys; sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__file__),'..'))
from fractions import Fraction
import modp
class FR(Fraction):
    def __new__(cls,v=0,d=None): return Fraction.__new__(cls,v) if d is None else Fraction.__new__(cls,v,d)
    @property
    def v(self): return self!=0
    def __add__(s,o): return FR(Fraction.__add__(s,o))
    __radd__=__add__
    def __sub__(s,o): return FR(Fraction.__sub__(s,o))
    def __rsub__(s,o): return FR(Fraction.__rsub__(s,o))
    def __mul__(s,o): return FR(Fraction.__mul__(s,o))
    __rmul__=__mul__
    def __truediv__(s,o): return FR(Fraction.__truediv__(s,o))
    def __rtruediv__(s,o): return FR(Fraction.__rtruediv__(s,o))
    def __pow__(s,e): return FR(Fraction.__pow__(s,e))
    def __neg__(s): return FR(Fraction.__neg__(s))
    def __hash__(s): return Fraction.__hash__(s)
modp.F=FR
from modp import AB
def det(M):
    M=[r[:] for r in M]; n=len(M); d=FR(1)
    for c in range(n):
        p=next((i for i in range(c,n) if M[i][c]!=0),None)
        if p is None: return FR(0)
        if p!=c: M[c],M[p]=M[p],M[c]; d=-d
        d*=M[c][c]
        for i in range(c+1,n):
            f=M[i][c]/M[c][c]
            if f: M[i]=[a-f*b for a,b in zip(M[i],M[c])]
    return d
n=int(sys.argv[1]); q=FR(2)
grid=[FR(j,400) for j in range(1,201)]
prev=None; changes=[]
for tt in grid:
    A,B=AB(n,q,tt,0)
    keys=sorted({k for v in A+B for k in v}); cols=[k for k in keys if k[0]==0]
    M=[[v.get(k,FR(0)) for k in cols] for v in A+B]
    s=det(M); sg=(s>0)-(s<0)
    if sg==0: changes.append(('zero',float(tt)))
    if prev is not None and sg!=prev and sg!=0: changes.append(('change',float(tt)))
    if sg: prev=sg
print(n,'grid t in (0,1/2], step 1/400:',changes if changes else 'no sign change, no zero',flush=True)
