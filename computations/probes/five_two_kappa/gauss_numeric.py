"""Numerical formal-Gaussian kappa_i of <5_2>_N at Ohtsuki saddle (mpmath). See gauss_exact.py for the exact Q(y0) version."""
import mpmath as mp, itertools
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
import sys as _sx; from pathlib import Path as _Px  # noqa: E401
_sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
from exact_algebraic import all_roots_mp  # exact: Z-poly + CRootOf cut (qou-sdx8)
Y=min(all_roots_mp([1, -3, 2, -1]), key=lambda r: abs(r - mp.mpc('0.3376','0.5623')))  # (y-1)^3 - y = y^3-3y^2+2y-1: exact Z-polynomial root, cut
X=1-1/Y
def Li(n,z):   # n<=1 integer: Li_n(z), rational for n<=0
    if n==1: return -mp.log(1-z)
    return mp.polylog(n,z)
K=8  # s-order
# polynomial arithmetic: dict {(a,b,p): coeff} for w1^a w2^b s^p, truncated p<=K
def mul(A,B):
    R={}
    for (a1,b1,p1),c1 in A.items():
        for (a2,b2,p2),c2 in B.items():
            p=p1+p2
            if p>K: continue
            k=(a1+a2,b1+b2,p); R[k]=R.get(k,0)+c1*c2
    return R
def add(A,B):
    R=dict(A)
    for k,c in B.items(): R[k]=R.get(k,0)+c
    return R
P={}
fact=mp.factorial
for k in range(3,K+3):  # V terms s^{k-2}
    P=add(P,{(k,0,k-2):Li(2-k,X)/fact(k),(0,k,k-2):2*Li(2-k,Y)/fact(k)})
for k in range(1,K+1):  # W0
    P=add(P,{(k,0,k):Li(1-k,X)/(2*fact(k)),(0,k,k):Li(1-k,Y)/fact(k)})
for m in range(1,4):
    bm=mp.bernoulli(2*m)/fact(2*m)
    for k in range(0,K+1):
        p=4*m-2+k
        if p<=K:
            P=add(P,{(k,0,p):bm*Li(2-2*m-k,X)/fact(k)}); P=add(P,{(0,k,p):2*bm*Li(2-2*m-k,Y)/fact(k)})
# exp(P)
E={(0,0,0):mp.mpf(1)}; term={(0,0,0):mp.mpf(1)}
for n in range(1,K+1):
    term=mul(term,P); term={k:c/n for k,c in term.items()}
    E=add(E,term)
# Hessian of V: V = Li2(x)+2Li2(y)-uv ; second derivs
H=mp.matrix([[Li(0,X),-1],[-1,2*Li(0,Y)]])
C=(-H)**-1
# Gaussian moments <w1^a w2^b> with covariance C (Isserlis)
from functools import lru_cache
@lru_cache(None)
def mom(a,b):
    if a<0 or b<0: return 0
    if (a+b)%2: return mp.mpf(0)
    if a==0 and b==0: return mp.mpf(1)
    # recurrence: <w1 * w1^{a-1} w2^b> = (a-1)C11<w1^{a-2}w2^b> + b C12 <w1^{a-1} w2^{b-1}>
    if a>0: return (a-1)*C[0,0]*mom(a-2,b)+b*C[0,1]*mom(a-1,b-1)
    return (b-1)*C[1,1]*mom(0,b-2)
coef=[mp.mpf(0)]*(K+1)
for (a,b,p),c in E.items(): coef[p]+=c*mom(a,b)
c=[coef[2*i] for i in range(K//2+1)]
# kappa: (1+sum kappa h^i) = e^{9h/8}(1+sum c_k h^k)
import mpmath
ser=[mp.mpf(1)]+[c[i] for i in range(1,len(c))]
ex=[mp.mpf(9)/8**1]  # placeholder
e98=[ (mp.mpf(9)/8)**i/mp.factorial(i) for i in range(len(ser))]
kap=[mp.fsum(e98[i-j]*ser[j] for j in range(i+1)) for i in range(len(ser))]
print("kappa:",[mp.nstr(k,20) for k in kap])
k1O=(1650*Y**2-3498*Y+2197)/12696+1
print("Ohtsuki kappa1:",mp.nstr(k1O,20))
detm=mp.det(-H); Wc=-0.5*mp.log(1-X)-mp.log(1-Y)
pref2=((-1j)*mp.exp(-3j*mp.pi/4))**2/detm*mp.exp(2*Wc)
print("omega^2 pref:",mp.nstr(pref2,15)," Ohtsuki:",mp.nstr(1j*(Y-1)/(2*Y+1),15))
import pickle; pickle.dump([str(k) for k in kap],open('kap.pkl','wb'))
