#!/usr/bin/env python3
"""T2 of PREREGISTRATION.md: reversed orientation M_R = Sum tau_k (f(R^_k) - f(1)), K = 20.

Same engine, slot f, colour weights and R^_k formula as computations/mtower_colour_fidelity.py
(centre chart = production; herm = backup). Letters (c, d, g) mean c*s_g + d in H_n(q), s_g - h = sigma_g^-1.
"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
import mtower_colour_fidelity as T  # noqa: E402  (sets paths, engine, WORK_DPS)
import mpmath as mp  # noqa: E402
from flint import arb  # noqa: E402

E, X = T.E, T.X
K = int(sys.argv[1]) if len(sys.argv) > 1 else 20
q = T.load_q_50dps()[0]
h = q - 1 / q
E.set_q(mp.nstr(q, T.WORK_DPS))
H = E.Q() - 1 / E.Q()
qinv = 1 / q
qis = T.qi_ladder_mpf(q + qinv, K + 2)
f = lambda x: T.slot_f_commring_mpf(x, q, qinv, eps=mp.mpf(10) ** -(T.WORK_DPS + 5))
tau = T.colour_weight_ladder_mpf(q, K)
f1 = f(mp.mpf(1))
hs = arb(mp.nstr(h, T.WORK_DPS))
s0, s1i = (1, arb(0), 0), (1, -hs, 1)
beta = [s0, s1i] * 3
# W^dag as in the production chart (f2c X.dag): the letters reversed. beta_Bor is the production cell-G word WG.
beta_dag = list(reversed(beta))
n = 3


def conv(w):
    o = []
    for c, d, g in X.shift(w)[0]:
        assert abs(c - 1) < mp.mpf(10) ** -60
        o.append((1, arb(mp.nstr(d, T.WORK_DPS)), g))
    return o


# Validation: the production proton piece p must reproduce the witness M_20 = -1.5125404176695... (centre chart).
wp = conv(T.F2C.WP)
Mp = mp.mpf(0)
for k in range(1, K + 1):
    a, b = E.centre_fidelity(wp, k, n, H)
    Mp += tau[k] * (f(1 / (qis[k + 1] ** n * T.to_mp(b) / T.to_mp(a) ** 2)) - f1)
print("validation: production piece p, centre chart, M_K =", mp.nstr(Mp, 20))


def rhat(word, k, chart):
    if chart == "centre":
        a, b = E.centre_fidelity(word, k, n, H)
        return qis[k + 1] ** n * T.to_mp(b) / T.to_mp(a) ** 2
    Jw = T.to_mp(E.J_hecke(word, k, n, H))
    Jd = T.to_mp(E.J_hecke(list(reversed(word)) + word, k, n, H))
    return qis[k + 1] ** n * Jd / Jw ** 2


import json  # noqa: E402
from q_parameter import vol_4_1_at  # noqa: E402
fU = q**2 * (q**2 - 1) / (q**4 + 1)
me = mp.mpf(str(T.CODATA.M_E_MEV))
U = me / fU
vol = vol_4_1_at(60)
tr = (4 + h**2 - 3*h**4 - h**6) / (h**2 + 4)
fbor = abs(tr) * qis[3] * qis[2] / q**3
I = 2 * vol / (1 - 1/q)**2 * fbor - 12
print("identity I (m_e units)", mp.nstr(I, 15), " I in U", mp.nstr(I * fU, 12), " (I+12) in U", mp.nstr((I + 12) * fU, 12))
for nm, word, chart in (("beta_Bor", beta, "centre"), ("beta_Bor", beta, "herm"), ("p", wp, "centre")):
    tot, parts = mp.mpf(0), []
    for k in range(1, K + 1):
        r = rhat(word, k, chart)
        tot += tau[k] * (f(r) - f1)
        if k in (1, 5, 10, 15, 20):
            parts.append(f"K={k}: {mp.nstr(tot, 10)} (R^={mp.nstr(r, 6)})")
    v = tot / fU                                     # M_R in m_e units (U = m_e/f_U)
    print(f"{nm:8s} {chart:6s} M_R = {mp.nstr(tot, 15)} U = {mp.nstr(v, 12)} m_e;  miss vs I: {mp.nstr((v - I) / I, 8)};  vs I+12: {mp.nstr((v - I - 12) / (I + 12), 8)}")
    print("    partial sums:", "; ".join(parts))
