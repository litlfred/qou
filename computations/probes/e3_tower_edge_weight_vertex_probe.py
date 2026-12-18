"""E3 preregistered test: can Bratteli tower edge weights (the vertex-operator source of
conj:vertex-operator-tower-graph) give mu_s/mu_d = 2[3][4]-1?  Exact Fraction arithmetic only.
Preregistration (fixed before running, no measured value used):
  edge weights  w+(d) = [d+1]/([2][d]),  w-(d) = [d-1]/([2][d]),  d in 2..6.
  Rules R1..R4 (single edge-weight ratios between cells d=3 (pion) and d=4 (kaon)):
    R1 w+(4)/w+(3)  R2 w-(4)/w-(3)  R3 w+(4)/w-(3)  R4 w-(4)/w+(3)
  Target P(q) = 2[3][4]-1.
Evaluated at q=1 (limit [n]=n) and at q=2 (generic), both exact.
"""
from fractions import Fraction as F
def qint(n, q):
    if q == 1: return F(n)
    return (q**n - q**(-n)) / (q - 1/q)
def run(q):
    qi = lambda n: qint(n, q)
    wp = lambda d: qi(d+1)/(qi(2)*qi(d)); wm = lambda d: qi(d-1)/(qi(2)*qi(d))
    rules = {"R1": wp(4)/wp(3), "R2": wm(4)/wm(3), "R3": wp(4)/wm(3), "R4": wm(4)/wp(3)}
    P = 2*qi(3)*qi(4) - 1
    return rules, P
for q in (F(1), F(2)):
    r, P = run(q)
    print("q =", q, " target P =", P, float(P))
    for k, v in r.items(): print("  ", k, v, float(v), "match" if v == P else "no")
# structural bound at q=1: every edge weight lies in [1/4, 3/4], so any single ratio is <= 3 < 12
ws = [F(d+1, 2*d) for d in range(2, 40)] + [F(d-1, 2*d) for d in range(2, 40)]
print("max single edge-weight ratio at q=1 over d<40:", max(a/b for a in ws for b in ws), "(target value at q=1: 23)")
