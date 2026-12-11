"""Exact check of the Podles -> E_r(2) contraction dilation covariance (scope a, Conditional). Fractions only."""
from fractions import Fraction as F
import random
random.seed(7)
r = F(10, 11); tau = r*r; q = 1/r
def br(k): return (q**k - q**-k)/(q - 1/q)
ok1 = all(tau**-l*(1-tau**l)*(1-tau**(l+1)) == (q - 1/q)**2*br(l)*br(l+1)/q for l in range(1, 13))
print("C1 Lambda_l = q^-1 (q-1/q)^2 [l][l+1], l<=12:", ok1)
def C(f, l):  # f: dict k->value, finite support
    ks = set(); [ks.update((k-1, k, k+1)) for k in f]
    g = lambda k: f.get(k, F(0))
    return {k: tau**-k*((1+tau**-l)*g(k) - r**-l*g(k+1) - r**-l*g(k-1)) for k in ks}
def T(f): return {k-1: v for k, v in f.items()}          # (Tf)(k)=f(k+1)
def eq(a, b):
    ks = set(a)|set(b); return all(a.get(k, F(0)) == b.get(k, F(0)) for k in ks)
def scale(f, c): return {k: c*v for k, v in f.items()}
res = {"tau": True, "r(decoy)": False, "tau^2(decoy)": False}
good = dec1 = dec2 = True
for l in range(-3, 4):
    for _ in range(5):
        f = {k: F(random.randint(-5, 5), random.randint(1, 4)) for k in range(-3, 4)}
        lhs = C(T(f), l); rhs = T(C(f, l))
        good &= eq(lhs, scale(rhs, tau))
        dec1 &= eq(lhs, scale(rhs, r)); dec2 &= eq(lhs, scale(rhs, tau*tau))
print("C2 C T = tau T C exact (bands -3..3):", good, "| decoy r holds:", dec1, "| decoy tau^2 holds:", dec2)
lam = lambda l: tau**-l*(1-tau**l)*(1-tau**(l+1))
print("C3 compact Lambda_{l+1}/Lambda_l:", [float(lam(l+1)/lam(l)) for l in range(1, 6)], "tau^-1 =", float(1/tau))
