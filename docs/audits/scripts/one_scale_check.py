"""Exact exponents (powers of the line scalar l, and rational powers of q). No measured value, no value of q."""
from fractions import Fraction as F
from math import gcd
for k in range(2,9):
  for kk in range(2,9):
    d=gcd(k,kk); y,x=kk//d,-k//d              # charges of V (degree k) and W (degree kk)
    rV=x*y-y*y; rW=x*y-x*x; r=x*y             # r_V l^(y^2) = r_W l^(x^2) = l^(xy)
    qV=-k*rV; qW=-kk*rW; idx=k*y*y+kk*x*x
    assert qV==qW==idx==k*kk*(k+kk)//d**2 and (k+kk)*r+idx==0
# charge relation: q_V=q_W iff (y-x)(k y+k' x)=0
assert all(((-2*(x*y-y*y))==(-3*(x*y-x*x)))==((y-x)*(2*y+3*x)==0) for x in range(-20,21) for y in range(-20,21))
# directions in C^5: exponent of q per squared charge = 1/trace(H^2)
Y=[F(-1,3)]*3+[F(1,2)]*2; T=[0,0,0,F(1,2),F(-1,2)]; Q=[a+b for a,b in zip(Y,T)]
tr=lambda a,b:sum(p*q for p,q in zip(a,b)); inv=lambda a:1/tr(a,a)
assert tr(Y,T)==0 and sum(Q)==0
print("per unit charge squared: 6Y:",inv([6*a for a in Y]),"Y:",inv(Y),"T3:",inv(T),"Q:",inv(Q),"ratio Q/T3:",inv(Q)/inv(T))
