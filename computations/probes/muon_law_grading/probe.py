"""Candidates for the factor h(q) of the muon law, and the count of coincidences in family H6. See PREREGISTRATION.md.

Diagnostic only: nothing wired or fitted. Exact polynomials in p; ball arithmetic for values.
"""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))

import numpy as np  # noqa: E402
from flint import arb, ctx  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

ctx.dps = 40
Q = arb(Q_50_DIGIT_STR)
P = 1 / Q
H = 1 - P
# Relative correction the comparison with CODATA 2022 would need, and its one-sigma range (audit 2026-12-26, outside every proof).
NEED, SIGMA = arb("-2.112e-7"), arb("0.22e-7")


def show(label, rel):
    print(f"  {label:34s} {rel.str(6, radius=False):>14s}   / needed = {(rel / NEED).str(4, radius=False)}")


def staircase_values(top):
    """Values at p of the Hilbert functions of A/I of socle degree <= top: 1, 2, ..., d, then non-increasing (Macaulay, two variables)."""
    p = float(P.mid())
    out = []
    for d in range(1, top + 2):
        # level[v] = values of the partial sums whose last coefficient is v
        level = {d: np.array([sum((n + 1) * p**n for n in range(d))])}
        out.extend(level.values())
        for n in range(d, top + 1):
            level = {v: np.concatenate([a for w, a in level.items() if w >= v]) + v * p**n for v in range(1, d + 1)}
            out.extend(level.values())
    return np.sort(np.concatenate(out))


def main() -> int:
    print("relative change of the law against V/hbar^2 at the proton q0; hbar =", H.str(12, radius=False))
    show("H1 free", arb(0))
    show("H2 vacuum removed (l = 1)", -H**2)
    show("H2 degrees 0 and 1 removed", -H**2 * (1 + 2 * P))
    for s in (-1, 1, 2):
        show(f"H3 shift {s}", P**s - 1)
    for a, b in ((1, 2), (1, 3), (2, 2)):
        show(f"H4 degrees {a}, {b}", H**2 / ((1 - P**a) * (1 - P**b)) - 1)
    for k in (1, 2, 12, 50, 100, 140, 147, 150):
        show(f"H5 relation in degree {k}", -(P**k))
    t = Q.log()
    show("S2 weight-2 part of the readout", H**2 * Q / t**2 - 1)

    print("\nH6, s = -1, -2, -3: number of Hilbert functions within one sigma of the target, and of eight displaced targets")
    # p^s (1/h^2 - l) h^2 - 1 = target  <=>  l = (1 - (1 + target) p^{-s}) / h^2
    for top in (8, 14, 18, 20, 22, 24, 25):
        values = staircase_values(top)
        row, chance = [], 0.0
        for s in (-1, -2, -3):  # expected hits per window, from the density in a window 0.1 wide around the undisplaced value
            mid = float(((1 - P ** (-s)) / H**2).mid())
            near = np.searchsorted(values, mid + 0.05) - np.searchsorted(values, mid - 0.05)
            chance += near / 0.1 * float((2 * SIGMA * P ** (-s) / H**2).mid())
        for shift in range(9):
            hits = 0
            for s in (-1, -2, -3):
                for sign in ((0,) if shift == 0 else (1,)):
                    target = NEED + sign * shift * arb("1e-5")
                    lo, hi = (float(((1 - (1 + target + e * SIGMA) * P ** (-s)) / H**2).mid()) for e in (1, -1))
                    hits += int(np.searchsorted(values, hi, "right") - np.searchsorted(values, lo))
            row.append(hits)
        print(f"  degree <= {top:2d}: {len(values):8d} functions; at the target {row[0]}; displaced {row[1:]}; expected by chance {chance:.2g}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
