"""Smallest bare mass m at which the crude loop count proves the one-loop ceiling for spin 1/2 (t g <= 1/2)."""
from math import exp
def ok(m,d):
  r={2:2,3:4,4:4}[d]; h=1/(m+d); c=1/(2*(d-1)); x=h*(2*d-1)
  if x>=.98: return False
  # terms: walks from one site 2d(2d-1)^(l-2), trace <= r/2, filling <= (l^2/4)(1-1/d), fourth power
  rho=sum(x**l*2*d/(2*d-1)**2/l*(r/2)*(l*l/4*(1-1/d))**4 for l in range(6,3000,2))
  return rho*2/(.5773*(1-exp(-2*c/3)))<=h**4*r/4
for d in (2,3,4):
  lo,hi=0,1e6
  for _ in range(60):
    mid=(lo+hi)/2; lo,hi=(lo,mid) if ok(mid,d) else (mid,hi)
  print("dimension",d,"ceiling proved for m >= %.0f"%hi)
