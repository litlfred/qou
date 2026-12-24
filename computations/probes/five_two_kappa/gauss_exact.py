"""Exact formal-Gaussian coefficients kappa_i of <5_2>_N in Q(y0), y0^3-3y0^2+2y0-1=0."""
from fractions import Fraction as Fr
import sympy as sp, mpmath as mp
class F:
    # a+b y+c y^2 , y^3 = 3y^2-2y+1
    __slots__=('v',)
    def __init__(s,v): s.v=tuple(Fr(x) for x in v)
    def __add__(s,o): o=lift(o); return F([a+b for a,b in zip(s.v,o.v)])
    __radd__=__add__
    def __neg__(s): return F([-a for a in s.v])
    def __sub__(s,o): return s+(-lift(o))
    def __rsub__(s,o): return lift(o)-s
    def __mul__(s,o):
        o=lift(o); a=s.v; b=o.v
        c=[Fr(0)]*5
        for i in range(3):
            for j in range(3): c[i+j]+=a[i]*b[j]
        # reduce y^4 = 3y^3-2y^2+y ; y^3=3y^2-2y+1
        c[3]+=3*c[4]; c[2]-=2*c[4]; c[1]+=c[4]; c[4]=0
        c[2]+=3*c[3]; c[1]-=2*c[3]; c[0]+=c[3]; c[3]=0
        return F(c[:3])
    __rmul__=__mul__
    def inv(s):
        # solve s*t=1 : matrix of multiplication
        cols=[ (s*F(e)).v for e in ([1,0,0],[0,1,0],[0,0,1])]
        M=sp.Matrix(3,3,lambda i,j: cols[j][i]); sol=M.LUsolve(sp.Matrix([1,0,0]))
        return F([Fr(int(sp.fraction(x)[0]),int(sp.fraction(x)[1])) for x in sol])
    def __truediv__(s,o): return s*lift(o).inv()
    def __rtruediv__(s,o): return lift(o)*s.inv()
    def __pow__(s,n):
        r=F([1,0,0])
        for _ in range(n): r=r*s
        return r
    def num(s,y): return sum(mp.mpf(a.numerator)/a.denominator*y**i for i,a in enumerate(s.v))
    def __repr__(s): return f"({s.v[0]}) + ({s.v[1]})*y + ({s.v[2]})*y^2"
def lift(o): return o if isinstance(o,F) else F([o,0,0])
Y=F([0,1,0]); one=F([1,0,0]); X=one-one/Y
z=sp.Symbol('z')
def Lineg(n):  # Li_{-n}(z) rational, n>=0 (Li_0 = z/(1-z))
    e=z/(1-z)
    for _ in range(n): e=sp.together(z*sp.diff(e,z))
    return sp.together(e)
LiCache={}
def Li(n,w):
    key=(n,w.v)
    if key in LiCache: return LiCache[key]
    e=Lineg(-n); num,den=sp.fraction(e)
    def ev(p):
        p=sp.Poly(p,z); r=F([0,0,0])
        for (d,),c in p.terms(): r=r+F([Fr(int(sp.fraction(c)[0]),int(sp.fraction(c)[1])),0,0])*(w**d)
        return r
    v=ev(num)/ev(den); LiCache[key]=v; return v
K=8
from math import factorial as fact
def mul(A,B):
    R={}
    for (a1,b1,p1),c1 in A.items():
        for (a2,b2,p2),c2 in B.items():
            p=p1+p2
            if p>K: continue
            k=(a1+a2,b1+b2,p); R[k]=R.get(k,F([0,0,0]))+c1*c2
    return R
def add(A,B):
    R=dict(A)
    for k,c in B.items(): R[k]=R.get(k,F([0,0,0]))+c
    return R
P={}
for k in range(3,K+3):
    P=add(P,{(k,0,k-2):Li(2-k,X)*Fr(1,fact(k))}); P=add(P,{(0,k,k-2):Li(2-k,Y)*Fr(2,fact(k))})
for k in range(1,K+1):
    P=add(P,{(k,0,k):Li(1-k,X)*Fr(1,2*fact(k))}); P=add(P,{(0,k,k):Li(1-k,Y)*Fr(1,fact(k))})
for m in range(1,K//4+2):
    bm=Fr(sp.bernoulli(2*m))/fact(2*m)
    for k in range(0,K+1):
        p=4*m-2+k
        if p<=K:
            P=add(P,{(k,0,p):Li(2-2*m-k,X)*(bm/fact(k))}); P=add(P,{(0,k,p):Li(2-2*m-k,Y)*(2*bm/fact(k))})
E={(0,0,0):one}; term={(0,0,0):one}
for n in range(1,K+1):
    term=mul(term,P); term={k:c*Fr(1,n) for k,c in term.items()}; E=add(E,term)
h00=Li(0,X); h11=2*Li(0,Y); h01=F([-1,0,0])
det=h00*h11-h01*h01   # det H ; -H inverse = -(1/det)[[h11,-h01],[-h01,h00]]
C00=-(h11/det); C11=-(h00/det); C01=h01/det
mem={}
def mom(a,b):
    if a<0 or b<0: return F([0,0,0])
    if (a+b)%2: return F([0,0,0])
    if a==0 and b==0: return one
    if (a,b) in mem: return mem[(a,b)]
    r=(C00*mom(a-2,b))*(a-1)+(C01*mom(a-1,b-1))*b if a>0 else (C11*mom(0,b-2))*(b-1)
    mem[(a,b)]=r; return r
coef=[F([0,0,0]) for _ in range(K+1)]
for (a,b,p),c in E.items(): coef[p]=coef[p]+c*mom(a,b)
c=[coef[2*i] for i in range(K//2+1)]
e98=[Fr(9,8)**i/fact(i) for i in range(len(c))]
kap=[sum((c[j]*e98[i-j] for j in range(i+1)),F([0,0,0])) for i in range(len(c))]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import sys as _sx; from pathlib import Path as _Px  # noqa: E401
_sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
from exact_algebraic import all_roots_mp  # exact: Z-poly + CRootOf cut (qou-sdx8)
y0=min(all_roots_mp([1, -3, 2, -1]), key=lambda r: abs(r - mp.mpc('0.3376','0.5623')))  # (y-1)^3 - y = y^3-3y^2+2y-1: exact Z-polynomial root, cut
for i,k in enumerate(kap):
    print(f"kappa_{i} =",k)
    print("   numeric:",mp.nstr(k.num(y0),20))
print("det(-H)=",(-1)*(-1)*det, "=> 2y0+1 relation:", det/(2*Y+1))
