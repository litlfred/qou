import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from fractions import Fraction
EMAX=12
R,e,u=ring("e,u",QQ)
X=sp.symbols('X')
f=sp.log(2*sp.sin(X))
NMAX=EMAX+3
der={}
cc=sp.symbols('c')
Pn=[None,cc]
for n in range(2,NMAX+12): Pn.append(sp.expand(-(1+cc**2)*sp.diff(Pn[-1],cc)))
for xc,cv in (('x0',1),('x1',-1)):
    der[xc]=[None]+[QQ(int(Pn[n].subs(cc,cv))) for n in range(1,NMAX+11)]
def trunc(p):
    return R({m:c for m,c in p.items() if m[0]<=EMAX})
def mul(a,b): return trunc(a*b)
def pw(a,n):
    r=R(1)
    for _ in range(n): r=mul(r,a)
    return r
import math
fact=lambda n: QQ(math.factorial(n))
# L(xc+d)-L(xc) without the f(xc)*d term: sum_{n>=2} f^{(n-1)}(xc) d^n/n!
# multiplied by 2/h = 2 e^-2: handle by computing in terms of d with d = e*u (+ shift); divide by e^2 at end (all terms have e^n, n>=2)
def Lpart(xc,d,sign):
    tot=R(0); dn=mul(d,d)
    for n in range(2,NMAX+1):
        tot+= der[xc][n-1]*dn*QQ(1)/fact(n)
        dn=mul(dn,d) if n<NMAX else dn
    return tot
d0=e*u; d1=e*u-e**2*QQ(1,2)
Lp=Lpart('x1',d1,1)-Lpart('x0',d0,1)
# divide by e^2 and multiply 2
A=R({(m[0]-2,m[1]):2*c for m,c in Lp.items()})
A=trunc(A)
# Frest: 1/2 (f(x+d)-f(x)) + h/12 f'(x+d) - h^3/720 f'''(x+d) + h^5/30240 f^(5)(x+d)
def ftay(xc,k,d,start=0):
    tot=R(0); dn=R(1)
    for n in range(0,NMAX):
        if k+n>=1 and not (k==0 and n==0):
            tot+=der[xc][k+n]*dn/fact(n)
        dn=mul(dn,d)
    return tot
Bc=[(1,QQ(1,12)),(3,QQ(-1,720)),(5,QQ(1,30240)),(7,QQ(-1,1209600))]
def Fr(xc,d):
    r=ftay(xc,0,d)*QQ(1,2)
    for k,c in Bc:
        r+= mul(c*e**(2*k), ftay(xc,k,d))
    return trunc(r)
A=trunc(A+2*Fr('x1',d1)-2*Fr('x0',d0))
# Gaussian: coefficient of u^2 e^0
c2=-A.coeff(u**2) if False else None
g=dict(A.items()).get((0,2),0)
print('u^2 e^0 coeff',g)
const=R({m:c for m,c in A.items() if m[1]==0})
rest=trunc(A-const-R({(0,2):g}))
print('const part (e-poly)',const)
# exp(rest) truncated
ex=R(1); term=R(1)
for n in range(1,EMAX+1):
    term=mul(term,rest)*QQ(1,n); ex=trunc(ex+term)
a=-g  # e^{-a u^2}
# moments ratio E[u^{2m}] = (2m-1)!!/(2a)^m
tot={}
for (pe,pu),c in ex.items():
    if pu%2: continue
    m=pu//2
    df=1
    for j in range(1,2*m,2): df*=j
    tot[pe]=tot.get(pe,QQ(0))+c*QQ(df)/(2*a)**m
# log of series in e
S=sp.symbols('S')
es=sp.symbols('eps')
ser=sum(sp.Rational(str(c))*es**k for k,c in tot.items())
lg=sp.series(sp.log(ser),es,0,EMAX+1).removeO()
cpoly=sum(sp.Rational(str(c))*es**k for (k,_),c in const.items())
print('log tot:',sp.expand(lg))
print('total h-series (excluding 2NG/pi - log 2):',sp.expand(lg+cpoly))
