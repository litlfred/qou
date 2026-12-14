#!/usr/bin/env python3
"""Post-hoc (not preregistered): Lyman ratios (E_n - E_1)/(E_2 - E_1), n = 2..40, under the
main and secondary deformations, relative to the rational Coulomb values. PR 14119 bounds the
measured deviation from rational ratios by 4.4e-6 over this range."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
from q_parameter import Q_MP  # noqa: E402

for label, a in [("main a = ln q0 / 2", mp.log(Q_MP) / 2), ("secondary a = ln q0", mp.log(Q_MP))]:
    s2 = mp.sinh(a)**2
    dE = lambda n: (1 - s2 / mp.sinh(a * n)**2) / 2
    dev = [(n, abs((dE(n) / dE(2)) / ((1 - mp.mpf(1) / n**2) / (mp.mpf(3) / 4)) - 1)) for n in range(3, 41)]
    nmax, worst = max(dev, key=lambda t: t[1])
    first = next(n for n, d in dev if d > mp.mpf("4.4e-6"))
    print(f"{label}: max rel dev {mp.nstr(worst, 6)} at n = {nmax}; first n above 4.4e-6: {first}")
