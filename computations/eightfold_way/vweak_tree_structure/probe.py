"""Tree-structure selection probe for v_weak (qou-vewd). See PREREGISTRATION.md. Exact mpmath."""
from itertools import combinations
from mpmath import mp, mpf, pi, polyroots
mp.dps = 60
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
        roots = polyroots([1, -C, -s*H, s*H*hb**2], maxsteps=500, extraprec=200)
        pos = [x.real for x in roots if abs(x.imag) < mpf(10)**-30 and x.real > 0]
        if pos:
          b = min(pos, key=lambda x: abs(x/meas-1)); rows.append((a,S,dn,b))
print("variants", len(rows))
for tol,name in ((SIG,"1 sigma"),(mpf("1e-4"),"1e-4")):
    hits=[x for x in rows if abs(x[3]/meas-1)<tol]
    print(f"within {name}: {len(hits)}")
    for x in hits: print("  a,S,D =", x[:3], mp.nstr(x[3]/meas-1,4))
for tol in (mpf("0.1"), mpf("1e-2"), mpf("1e-3")):
    print("within", tol, sum(1 for x in rows if abs(x[3]/meas-1)<tol))
