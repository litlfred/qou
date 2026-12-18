"""Check: production trace is tr(1)=1 at every n, and the framed trace of one bond
letter joining separate components is exactly 1/[2] (N=2). Scope (a); wires nothing."""
import sys, os
sys.path[:0] = [os.path.join(os.path.dirname(__file__), p) for p in ("../..", "../../substrate")]
import mpmath as mp
from math import factorial
from q_parameter import Q_MP as Q0
from wedderburn_jones_markov import y_lambda_at
from _precision import set_compute_dps
set_compute_dps(40)
def flam(l):
    lc = [sum(1 for r in l if r > j) for j in range(l[0])]; p = 1
    for i, r in enumerate(l):
        for j in range(r): p *= (r - j - 1) + (lc[j] - i - 1) + 1
    return factorial(sum(l)) // p
for n in (3, 6, 9):
    y = y_lambda_at(n, Q0)
    print("tr(1) n=%d: %s" % (n, mp.nstr(mp.fsum(mp.mpf(str(v)) * flam(tuple(k)) for k, v in y.items()), 30)))
mu = Q0 + 1 / Q0; z = Q0**3 / (Q0**2 + 1)
print("q^-2 z_D =", mp.nstr(Q0**-2 * z, 30), " 1/[2] =", mp.nstr(1 / mu, 30))
print("ln[2] =", mp.nstr(mp.log(mu), 20))
