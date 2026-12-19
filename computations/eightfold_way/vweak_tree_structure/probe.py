"""Tree-structure selection probe for v_weak (qou-vewd). See PREREGISTRATION.md. Exact mpmath."""
from itertools import combinations
from mpmath import mp, mpf, pi, sqrt, cbrt, cos, acos
mp.dps = 60

def real_roots(b, c, d):
    """Real roots of x^3 + b x^2 + c x + d, closed form (Cardano / trigonometric)."""
    sh = b/3
    P = c - b*b/3
    Q = 2*b**3/27 - b*c/3 + d
    disc = (Q/2)**2 + (P/3)**3
    if disc > 0:
        w = sqrt(disc)
        return [cbrt(-Q/2 + w) + cbrt(-Q/2 - w) - sh]
    if P == 0:
        return [-sh]
    m = 2*sqrt(-P/3)
    th = acos(3*Q/(P*m))/3
    return [m*cos(th - 2*pi*k/3) - sh for k in range(3)]
q = mpf("1.10997858275138080759")
def qi(n): return (q**n - q**(-n)) / (q - 1/q)
hb = 1 - 1/q
meas = mpf("246.21965")/mpf("0.938272088")
SIG = mpf("267e-9")
P = 1/pi; H = qi(2)/(8*pi); s = -1
rows = []
for a in (0,1,2):
  for r in (2,3,4):
    for S in combinations((2,4,6,8,10,12), r):
      for dn, D in (("1", mpf(1)), ("[2]/2", qi(2)/2)):
        T = q**a
        for k in S: T *= qi(k)
        C = T*D + P
        pos = [x for x in real_roots(-C, -s*H, s*H*hb**2) if x > 0]
        if pos:
          b = min(pos, key=lambda x: abs(x/meas-1)); rows.append((a,S,dn,b))
print("variants", len(rows))
for tol,name in ((SIG,"1 sigma"),(mpf("1e-4"),"1e-4")):
    hits=[x for x in rows if abs(x[3]/meas-1)<tol]
    print(f"within {name}: {len(hits)}")
    for x in hits: print("  a,S,D =", x[:3], mp.nstr(x[3]/meas-1,4))
for tol in (mpf("0.1"), mpf("1e-2"), mpf("1e-3")):
    print("within", tol, sum(1 for x in rows if abs(x[3]/meas-1)<tol))
