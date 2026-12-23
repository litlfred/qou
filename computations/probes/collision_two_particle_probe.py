"""The two-particle (one-bond) collision landscape: LP dual, penalty and Lagrangian heights.

Follow-up to collision_lagrangian_height_probe (owner chose 2026-11-28: "First try
the two-particle case").  The 3-particle chain had a degenerate LP dual, and most
Lagrangian minima were unconfined.  This asks the same questions one size down.

System: H_6 (6 strands), particles V^{k_i} on windows 0 and 1 (k_i in 1..6),
one bond (generators 2, 1) with power m in 1..3.  Reading 3 on the bonded group
(H_6 blocks with y > 0, convention D) and on each particle alone (H_3).  Cost =
crossings = 2(k0 + k1) + 4m.  Moves change one coordinate by +-1.  Proton pin.
The LP dual is certified in mpmath exactly as in the A=3 probe; scipy only
locates the point.  Model units.  Mathematics only.
"""
from __future__ import annotations

import sys
import time
from itertools import product
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import chain_reaction_cascade_probe as P  # noqa: E402
import collision_lagrangian_height_probe as L  # noqa: E402
import mpmath as mp  # noqa: E402

KS = range(1, 7)
MS = range(1, 4)


def nbrs2(s):
    out = []
    for i in range(3):
        lo, hi = (1, 6) if i < 2 else (1, 3)
        for d in (-1, 1):
            x = s[i] + d
            if lo <= x <= hi:
                t = list(s)
                t[i] = x
                out.append(tuple(t))
    return out


def main() -> int:
    from qou_substrate.precision import set_compute_dps  # noqa: PLC0415
    t0 = time.time()
    set_compute_dps(max(P.DPS, mp.mp.dps))
    q = mp.mpf(P.Q_50_DIGIT_STR)
    h = q - 1 / q
    C6, C3 = P.Chars(6, q), P.Chars(3, q)
    states = [(k0, k1, m) for k0, k1 in product(KS, repeat=2) for m in MS]
    chi, cost = {}, {}
    for s in states:
        k0, k1, m = s
        w = P.joint([k0, k1], [], h) + P.bond(0, h) * m
        ch = list(C6.chi(w, s))
        for ki in (k0, k1):
            ch += list(C3.chi(P.V(0, h) * ki, ("a", ki)))
        chi[s], cost[s] = ch, 2 * (k0 + k1) + 4 * m
    print(f"chars done, wall {time.time() - t0:.0f} s", flush=True)
    names = [f"group{lam}" for lam, _, _ in C6.blocks]
    for j in range(2):
        names += [f"alone{j}{lam}" for lam, _, _ in C3.blocks]
    res = L.analyse("A=2", states, states, chi, cost, nbrs2, names)
    viol = {s: mp.fsum(max(mp.mpf(0), -x) for x in chi[s]) for s in states}
    res["confined"] = [[list(s), int(cost[s])] for s in states if viol[s] < L.TOL]
    print(f"confined: {res['confined']}", flush=True)
    print(f"wall {time.time() - t0:.0f} s", flush=True)

    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder("collision-two-particle-probe", engine="python", start_time=t0)
    wb.set_description(
        "Two-particle (one-bond) collision landscape in H_6: certified LP dual of the reading-3 "
        "constraints, penalty height c + mu*viol and Lagrangian height c - mu*.chi, local minima, "
        "metastable confined states and gaps. Convention D, proton pin. Model units. "
        "Lean: QOU.Optimization.CollisionBarrier.")
    wb.add_parameter("q0", P.Q_50_DIGIT_STR)
    wb.add_parameter("dps", P.DPS)
    wb.add_parameter("k_range", [1, 6])
    wb.add_parameter("m_range", [1, 3])
    wb.add_data("A2", res)
    print(f"witness -> {wb.save()}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
