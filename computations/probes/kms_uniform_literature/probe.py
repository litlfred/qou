"""KMS/Haar versus uniform state at the weak vertex. Preregistered: PREREGISTRATION.md (#12597).

Exact checks in sympy; numerics in mpmath at 80 dps. No float64. q0 is illustration only and
F_REQ is a comparison target only; neither enters an identity.
"""
import json
import random
import sys

import sympy as sp
from mpmath import mp, mpf, tanh, log, atanh, sqrt as msqrt
from qou_substrate.precision import COMPUTE_DPS, set_compute_dps

set_compute_dps(max(80, COMPUTE_DPS + 10))  # swarm rule: >= 80 dps, 10 above the repo default
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
Q0 = Q_MP  # proton pin q0 (the convention-D audits of 2026-12-06 used its 30-digit prefix)
F_REQ = mpf("0.824946708")  # needed multiplier on the scored Q (comparison target only)

q = sp.symbols("q", positive=True)


def qint(n, x=q):
    return sum(x ** (n - 1 - 2 * i) for i in range(n))  # [n] as a Laurent polynomial


two = qint(2)
o = (q - 1 / q) / (q + 1 / q)
out = {}

# T1
dens_top = (two / 2) * q ** -1
t1 = [sp.simplify(dens_top - 1 / (1 + o)) == 0,
      sp.simplify((1 + o) ** -2 - q ** -2 * (two / 2) ** 2) == 0,
      sp.simplify((two / 2) ** 2 - 1 / (1 - o ** 2)) == 0]
out["T1"] = all(t1)

# T2
dens_bot = (two / 2) * q
t2 = [sp.simplify(dens_bot ** 2 - (1 - o) ** -2) == 0,
      sp.simplify(dens_bot ** 2 / dens_top ** 2 - q ** 4) == 0]
out["T2"] = all(t2)

# T3: [n]/n - 1 = (1/n) * sum_i (q^(n-1-2i) - 1), paired terms q^m + q^-m - 2 = (q^(m/2)-q^(-m/2))^2 >= 0
t3 = []
for n in range(1, 9):
    expr = sp.expand(qint(n) - n)
    pairs = sum((q ** sp.Rational(m, 2) - q ** sp.Rational(-m, 2)) ** 2
                for m in range(n - 1, 0, -2))
    t3.append(sp.simplify(expr - pairs) == 0)
num = {n: mpf(sum(Q0 ** (n - 1 - 2 * i) for i in range(n))) / n for n in range(1, 11)}
out["T3"] = all(t3) and all(num[n] > 1 for n in range(2, 11))
out["T3_ratio_q0"] = {str(n): sp.N(sp.Float(str(num[n]), 30), 12).__str__() for n in range(2, 11)}


# T4
def hits(qv):
    h = []
    for n in range(2, 11):
        r = mpf(sum(qv ** (n - 1 - 2 * i) for i in range(n))) / n
        for k in range(-4, 0):
            v = r ** k
            if abs(v / F_REQ - 1) < mpf("0.01"):
                h.append((n, k, mp.nstr(v / F_REQ - 1, 12)))
    return h


obs = hits(Q0)
rng = random.Random(12597)
decoy_counts = [len(hits(mpf("1.05") + mpf("0.12") * mpf(rng.random()))) for _ in range(200)]
out["T4_observed"] = obs
out["T4_observed_count"] = len(obs)
out["T4_decoy_mean"] = sum(decoy_counts) / len(decoy_counts)

# T5: Temperley-Lieb check for xi = q^(-1/2) e1(x)e2 - q^(1/2) e2(x)e1
s = sp.symbols("s", positive=True)  # s = q^(1/2)
xi = sp.zeros(4, 1)
xi[1], xi[2] = 1 / s, -s  # basis e1e1, e1e2, e2e1, e2e2
e = xi * xi.T / (xi.T * xi)[0]
I2 = sp.eye(2)
E1, E2 = sp.kronecker_product(e, I2), sp.kronecker_product(I2, e)
lam = (s ** 2 + s ** -2) ** 2
t5a = sp.simplify(E1 * E2 * E1 - E1 / lam) == sp.zeros(8, 8)
A_abs_eigs = [1 / s, s]  # |A| eigenvalues; scalar iff s = 1
t5b = sp.solve(sp.Eq(lam, 4), s) == [1]
out["T5"] = bool(t5a and t5b)

# T6
oq = tanh(log(Q0))
beta = atanh(1 / msqrt(F_REQ) - 1) / log(Q0)
out["T6_beta"] = sp.N(sp.Float(str(beta), 40), 15).__str__()
out["T6_o_q0"] = sp.N(sp.Float(str(oq), 40), 15).__str__()

# T7
two_q0 = Q0 + 1 / Q0
out["T7"] = bool(2 < two_q0 < 3)
out["T7_two_q0"] = sp.N(sp.Float(str(two_q0), 40), 15).__str__()

out["allPreregisteredExactPassed"] = all([out["T1"], out["T2"], out["T3"], out["T5"], out["T7"]])
json.dump(out, sys.stdout, indent=1, default=str)
print()
