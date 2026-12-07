# T1 and T2 of PREREGISTRATION.md. Exact rational arithmetic (fractions.Fraction).
# Measured masses on the comparison side only.
from fractions import Fraction as F
from math import gcd
import itertools
q = F('1.109978582751380807'); hq = 1 - 1/q
mp_ = F('938.27208943'); mpi = F('139.57039'); s_mpi = F('0.00018')
def qint(n): return sum(q**(n-1-2*i) for i in range(n))  # symmetric [n]_q
pred = F(3,2)*hq*mp_
print("T1 miss MeV", float(pred-mpi), " in sigma", float((pred-mpi)/s_mpi), " pass", abs(pred-mpi) <= 3*s_mpi)
r = mp_/mpi; tol = F('8.74e-4')
cs = sorted({F(a,b) for a in range(1,7) for b in range(1,7) if gcd(a,b)==1})
vals = {}
for j,k,n,l in itertools.product(range(-2,3), range(-2,3), (2,3,4), (-1,0,1)):
    if l == 0 and n != 2: continue  # l = 0: one copy of X
    X = q**j * hq**k * qint(n)**l
    if X == 1: continue
    for c in cs:
        vals.setdefault(c*X, f"c={c} q^{j} hq^{k} [{n}]^{l}")
print("distinct readings", len(vals))
hits = [(float(v/r-1), d) for v, d in vals.items() if abs(v/r-1) <= tol]
for h in sorted(hits, key=lambda t: abs(t[0])): print("hit", h)
print("note: the reading under test, c=2/3 X=1/hq, sits at", float(F(2,3)/hq/r-1), "(just outside tol by rounding)")
