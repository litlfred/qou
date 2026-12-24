#!/usr/bin/env python3
"""T1b of PREREGISTRATION.md: M_S on the bare Borromean word beta_Bor = (s0 s1^-1)^3, K = 20.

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
out = {}
for chart in ("centre", "herm"):
    tot = mp.mpf(0)
    for k in range(1, K + 1):
        if chart == "centre":
            a, b = E.centre_fidelity(beta, k, n, H)
            Jw, b = T.to_mp(a), T.to_mp(b)   # (J_k(W), J_k(E_Z W^+ E_Z W)), as in _j_task's ':Z' branch
            r = qis[k + 1] ** n * b / Jw ** 2
        else:
            Jw = T.to_mp(E.J_hecke(beta, k, n, H))
            Jd = T.to_mp(E.J_hecke(beta_dag + beta, k, n, H))
            r = qis[k + 1] ** n * Jd / Jw ** 2
        tot += tau[k] * (f(1 / r) - f1)
    out[chart] = tot
fU = q**2 * (q**2 - 1) / (q**4 + 1)
me = mp.mpf(str(T.CODATA.M_E_MEV))
U_fu = me / fU
import json  # noqa: E402
U_tow = mp.mpf(json.loads((HERE.parent.parent / "mtower-colour-fidelity.witness.json").read_text())["data"]["units_MeV"]["U1_me_over_f"])  # tower-summed
target = -12 * me
print("q0", mp.nstr(q, 20), "K", K, "f(1)", mp.nstr(f1, 15))
for chart, M in out.items():
    for nm, U in (("m_e/f_U", U_fu), ("tower-summed U", U_tow)):
        v = U * M
        print(f"{chart:6s} M_S = {mp.nstr(M, 15):>20s}  U={nm:15s} -> {mp.nstr(v, 12)} MeV   rel miss vs -12 m_e: {mp.nstr((v - target) / abs(target), 8)}")
