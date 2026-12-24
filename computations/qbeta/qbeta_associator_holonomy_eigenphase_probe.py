#!/usr/bin/env python3
"""Non-trace check: eigenphase of the open-path KZ holonomy Phi in the sl2 spin-1/2^3 rep.
Preregistration: docs/audits/2026-12-06-associator-defect-accuracy-error-test.md (Addendum 2).
Exact Fractions for K, W3, tr(KW3); mpmath only for the display of theta.
"""
from fractions import Fraction as F
import itertools
def kron(A,B):
    n,m=len(A),len(B); return [[A[i//m][j//m]*B[i%m][j%m] for j in range(n*m)] for i in range(n*m)]
def mm(A,B):
    n=len(A); return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def sub(A,B): return [[A[i][j]-B[i][j] for j in range(len(A))] for i in range(len(A))]
def add(A,B): return [[A[i][j]+B[i][j] for j in range(len(A))] for i in range(len(A))]
def com(A,B): return sub(mm(A,B),mm(B,A))
tr=lambda A: sum(A[i][i] for i in range(len(A)))
I2=[[F(1),F(0)],[F(0),F(1)]]
P=[[F(0)]*4 for _ in range(4)]
for a,b in itertools.product(range(2),repeat=2): P[2*b+a][2*a+b]=F(1)
tp=[[P[i][j]-(F(1,2) if i==j else 0) for j in range(4)] for i in range(4)]
t12=kron(tp,I2); t23=kron(I2,tp)
K=com(t12,t23); W3=add(com(t12,K),com(K,t23))
print("tr(K W3) =",tr(mm(K,W3)))
KW=mm(K,W3); WK=mm(W3,K); anti=add(KW,WK)
print("{K,W3} == 0 on full 8-dim space:",all(x==0 for r in anti for x in r))
K2=mm(K,K); print("tr K^2 =",tr(K2)," -> kappa^2 = -tr(K^2)/4 =",-tr(K2)/4)
kap2=-tr(K2)/4
try:
    from mpmath import mp,mpf,zeta,pi,log,sqrt
    from qou_substrate import set_compute_dps, q_at
    set_compute_dps()
    h=log(q_at()); a=h**2/24; b=zeta(3)*h**3/(2*pi)**3; kap=sqrt(mpf(kap2.numerator)/kap2.denominator)
    th_even=a*kap; th_kz=sqrt((a*kap)**2+36*b**2)
    print("theta(even rational, through deg 3) =",mp.nstr(th_even,10))
    print("theta(KZ, through deg 3)            =",mp.nstr(th_kz,10))
    print("relative shift (KZ-even)/even       =",mp.nstr((th_kz-th_even)/th_even,6)," ; predicted 18 b^2/(a kappa)^2 =",mp.nstr(18*b**2/(a*kap)**2,6))
except ImportError: print("display skipped")
