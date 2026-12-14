#!/usr/bin/env python3
"""Confirm the two deuteron pins of scan_K12 at K = 20: g_2H(q) - B_AME(2H)/m_e at each K = 12 root,
then one Newton step with the K = 12 slope (central difference, dq = 1e-4)."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import tower_pin as P  # noqa: E402
mp = P.mp


def g2h(q, K):
    M = P.tower(mp.nstr(q, 30), K)
    hb = 1 - 1 / q
    u = (q ** 4 + 1) / (q ** 2 * (q ** 2 - 1)) / (1 - hb ** 2)
    return (M["spect.n"] - M["bond.n"]) * u, M["tail"] * u


P.SHAPES = {k: v for k, v in P.SHAPES.items() if k in ("spect.n", "bond.n")}
t = P.ame(1, 2)
q = mp.mpf(P.ARGV[0])
g20, tail = g2h(q, 20)
d = mp.mpf("1e-4")
slope = (g2h(q + d, 12)[0] - g2h(q - d, 12)[0]) / (2 * d)
qn = q - (g20 - t) / slope
print(f"q12 = {mp.nstr(q, 12)}  g20 - target = {mp.nstr(g20 - t, 6)}  (tail bound {mp.nstr(tail, 3)})"
      f"  slope12 = {mp.nstr(slope, 6)}  q20 ~ {mp.nstr(qn, 10)}")
