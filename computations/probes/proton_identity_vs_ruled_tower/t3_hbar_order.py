#!/usr/bin/env python3
"""T3 of PREREGISTRATION.md: hbar order of the tower on beta_Bor vs the proton identity, q -> 1."""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
import mtower_colour_fidelity as T  # noqa: E402
import mpmath as mp  # noqa: E402
from flint import arb  # noqa: E402
from q_parameter import vol_4_1_at  # noqa: E402

E = T.E
K, n = 20, 3
vol = vol_4_1_at(60)
print("12 Vol =", mp.nstr(12 * vol, 12))
for qs in ("1.2", "1.1", "1.05", "1.02"):
    q = mp.mpf(qs)
    E.set_q(mp.nstr(q, T.WORK_DPS))
    H = E.Q() - 1 / E.Q()
    h, qinv = q - 1 / q, 1 / q
    qis = T.qi_ladder_mpf(q + qinv, K + 2)
    f = lambda x: T.slot_f_commring_mpf(x, q, qinv, eps=mp.mpf(10) ** -(T.WORK_DPS + 5))  # noqa: E731
    tau = T.colour_weight_ladder_mpf(q, K)
    f1 = f(mp.mpf(1))
    hs = arb(mp.nstr(h, T.WORK_DPS))
    beta = [(1, arb(0), 0), (1, -hs, 1)] * 3
    ms = mr = mp.mpf(0)
    for k in range(1, K + 1):
        a, b = E.centre_fidelity(beta, k, n, H)
        r = qis[k + 1] ** n * T.to_mp(b) / T.to_mp(a) ** 2
        ms += tau[k] * (f(1 / r) - f1)
        mr += tau[k] * (f(r) - f1)
    hb = 1 - 1 / q
    tr = (4 + h**2 - 3*h**4 - h**6) / (h**2 + 4)
    I = 2 * vol / hb**2 * abs(tr) * qis[3] * qis[2] / q**3 - 12
    print(f"q={qs:5s} hbar^2*I = {mp.nstr(hb**2 * I, 10):>12s}  M_S = {mp.nstr(ms, 8):>12s}  M_R = {mp.nstr(mr, 8):>12s}"
          f"  hbar^2*M_S = {mp.nstr(hb**2 * ms, 6):>11s}  hbar^2*M_R = {mp.nstr(hb**2 * mr, 6):>11s}  tail tau_K={mp.nstr(tau[K], 3)}")
