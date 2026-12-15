#!/usr/bin/env python3
"""Arm T (addendum 6): the one-pion tensor term on production's ordered FCC sites. Certified arb sums, no grid, no float.

Sites v = (x, y, z) integer with x + y + z even; nearest-neighbour length sqrt2 lattice units = d = (3/2) lam_pi, so
x_pi = r / lam_pi = (3 / (2 sqrt2)) |v|. Isospin layers perpendicular to z (tau_z = +1 on even z); spins +-z with
s = (-1)^x (Cook's layering, as in bulk_terms_site_geometry addendum 6). Pair energy c tau.tau [s s Y + S12 T].
g(v) = Y + (3 v_z^2/|v|^2 - 1) T; S_same = sum_{v != 0, v_z even} (-1)^{v_x} g, S_cross the same over v_z odd.
Strength (a reading): 3 c Y(3/2) = b_pair. Reading D: a_T = c S_same, Wigner-like linear coefficient c(S_same - S_cross).
Reading U: a_T^U = (c/2)(S_same + S_cross).
Tail: every |v| >= R term has |g| <= 3 T(x), the shell R <= |v| < R+1 holds at most (2R + 3)^3 points, and past
R0 the shell bounds fall by a factor below 1/2 per step, so the remainder is at most twice the first omitted bound.
Usage: tensor.py
"""
import json
from pathlib import Path

import flint
from flint import arb

flint.ctx.prec = 200
HERE = Path(__file__).resolve().parent
R0 = 40                                    # explicit sum over |v| < R0 (lattice units)
K = arb(3) / (2 * arb(2).sqrt())           # x_pi per lattice unit
B_PAIR = arb("2.278280187")                # production b_pair, MeV (af-layer.json); the strength reading


def Y(x):
    return (-x).exp() / x


def T(x):
    return (1 + 3 / x + 3 / (x * x)) * Y(x)


def sums():
    s = {"same_Y": arb(0), "same_T": arb(0), "cross_Y": arb(0), "cross_T": arb(0)}
    yv, tv = {}, {}
    for vx in range(-R0, R0 + 1):
        for vy in range(-R0, R0 + 1):
            for vz in range(-R0, R0 + 1):
                n = vx * vx + vy * vy + vz * vz
                if n == 0 or (vx + vy + vz) % 2 or n >= R0 * R0:
                    continue
                if n not in yv:
                    x = K * arb(n).sqrt()
                    yv[n], tv[n] = Y(x), T(x)
                sgn = -1 if vx % 2 else 1
                ang = arb(3 * vz * vz) / n - 1
                key = "same" if vz % 2 == 0 else "cross"
                s[key + "_Y"] += sgn * yv[n]
                s[key + "_T"] += sgn * ang * tv[n]
    return s


def tail_bound():
    """Bound on sum over |v| >= R0 of 3 T(x): shells k = R0, R0+1, ..., each <= (2k+3)^3 * 3 T(K k)."""
    first = (2 * R0 + 3) ** 3 * 3 * T(K * R0)
    ratio = arb((2 * R0 + 5) ** 3) / arb((2 * R0 + 3) ** 3) * T(K * (R0 + 1)) / T(K * R0)  # both factors fall with k
    assert ratio < arb(1) / 2, ratio
    return 2 * first


s = sums()
tb = tail_bound()
S_same = s["same_Y"] + s["same_T"]
S_cross = s["cross_Y"] + s["cross_T"]
err = arb(0, tb.upper())
S_same += err
S_cross += err
c = B_PAIR / (3 * Y(arb(3) / 2))
out = {
    "c_MeV": c, "x_nn": arb(3) / 2,
    "S_same": S_same, "S_same_central_Y": s["same_Y"], "S_same_tensor_T": s["same_T"],
    "S_cross": S_cross, "S_cross_central_Y": s["cross_Y"], "S_cross_tensor_T": s["cross_T"],
    "tail_bound": tb,
    "a_T_reading_D_MeV": c * S_same,
    "wigner_linear_reading_D_MeV": c * (S_same - S_cross),
    "a_T_reading_U_MeV": c / 2 * (S_same + S_cross),
    "target_MeV_A208": "2.2", "target_MeV_bulk": "2.9",
}
(HERE / "tensor.json").write_text(json.dumps(out, indent=1, default=lambda v: v.str(15, radius=True)) + "\n")
print(json.dumps(out, indent=1, default=lambda v: v.str(8, radius=False)))
