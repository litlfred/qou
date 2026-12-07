# T1 and T2 of PREREGISTRATION.md. mpmath 30 dps. Measured masses on the comparison side only.
from mpmath import mp, mpf, fabs
from math import gcd
import itertools
mp.dps = 30
q = mpf('1.109978582751380807'); hq = 1 - 1/q
mp_ = mpf('938.27208943'); mpi = mpf('139.57039'); s_mpi = mpf('0.00018')
def qint(n): return sum(q**(n-1-2*i) for i in range(n))  # symmetric [n]_q
pred = mpf(3)/2*hq*mp_
print("T1 miss MeV", pred-mpi, " in sigma", (pred-mpi)/s_mpi, " pass", fabs(pred-mpi) <= 3*s_mpi)
r = mp_/mpi; tol = mpf('8.74e-4')
cs = sorted({mpf(a)/b for a in range(1,7) for b in range(1,7) if gcd(a,b)==1})
vals = {}
for j,k,n,l in itertools.product(range(-2,3), range(-2,3), (2,3,4), (-1,0,1)):
    if l == 0 and n != 2: continue  # avoid duplicate X when l = 0
    X = q**j * hq**k * qint(n)**l
    if fabs(X-1) < mpf('1e-25'): continue
    for c in cs:
        v = c*X; key = mp.nstr(v, 15)
        vals.setdefault(key, (v, f"c={c} q^{j} hq^{k} [{n}]^{l}"))
print("distinct readings", len(vals))
hits = [(float(v/r-1), d) for v, d in vals.values() if fabs(v/r-1) <= tol]
for h in sorted(hits, key=lambda t: abs(t[0])): print("hit", h)
print("note: the reading under test, c=2/3 X=1/hq, sits at", float((mpf(2)/3/hq)/r-1), "(just outside tol by rounding)")
