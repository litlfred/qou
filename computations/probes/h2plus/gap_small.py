#!/usr/bin/env python3
"""Sigma_g gap certificate for small R (issue 16411): certified_cell.gap_cell with the radial Schur
bound replaced by the validated shooting count of validated_radial.py (same p0, R1 and logic)."""
from __future__ import annotations

import sys
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certified_separated as CS  # noqa: E402
import certify_c5_residual as C5  # noqa: E402
import validated_radial as VR  # noqa: E402
from certify_c5_expect import sqrt_up  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402


def gap_cell_small(R0, R1, beta, N_ang=12):
    """Prove: for every R in [R0, R1], no excited Sigma_g level lies below beta."""
    R0, R1, beta = F(R0), F(R1), F(beta)
    x = -beta / 2 * R0 * R0
    p0 = 1 / sqrt_up(1 / x)
    p0 = F((p0.numerator * 10 ** 12) // p0.denominator, 10 ** 12)
    assert p0 * p0 <= x
    Ma, Ga, Ka, ca = CS.angular(p0, N_ang)

    def ok(first_rad, first_ang):
        test_ang = (lambda y: CS.top_below(Ma, Ga, Ka, ca, y)) if first_ang else (lambda y: C5.second_below(Ma, Ga, Ka, ca, y))
        m = CS._halve_upper(test_ang, F(-400), F(400), 60)
        if not test_ang(m):
            return False
        n = VR.count_above(R1, p0, -m)
        return n is not None and n <= (0 if first_rad else 1)
    return {"p0": str(p0)} if ok(True, False) and ok(False, True) else None


if __name__ == "__main_test__":
    import time
    for R0, R1, b in [(F(2, 10), F(21, 100), F(-1)), (F(1, 10), F(105, 1000), F(-1)), (F(31, 100), F(34, 100), F(-6, 5))]:
        t = time.time()
        print(float(R0), float(R1), float(b), gap_cell_small(R0, R1, b), round(time.time() - t, 1), flush=True)


def run_cells(R_lo=F(1, 50), R_hi=F(3, 5)):
    """Cells covering [R_lo, R_hi] (width about R/20, rational ends); best beta per cell."""
    cells, R = [], F(R_lo)
    while R < R_hi:
        w = max(F(1, 1000), F(round(R * 1000 / 20)) / 1000)
        R1 = min(R + w, F(R_hi))
        beta = None
        for b in (F(-11, 20), F(-3, 5), F(-7, 10), F(-4, 5), F(-1)):
            if gap_cell_small(R, R1, b):
                beta = b
                break
        assert beta is not None, ("no gap", R, R1)
        cells.append((R, R1, beta))
        R = R1
    return cells


def united_atom_level(R):
    """R < 1/8: second Sigma_g level >= -1/(2(1 - 8R)) (H(R) >= (1 - 8R) T - 2/r, plan doc)."""
    R = F(R)
    assert 8 * R < 1
    return -1 / (2 * (1 - 8 * R))


if __name__ == "__main__":
    import json
    import time
    t0 = time.time()
    cells = run_cells()
    out = {"computation": "h2plus-gap-small", "issue": 16411, "arithmetic": "exact rationals",
           "below": {"R_max": "1/50", "level_lower_bound": str(united_atom_level(F(1, 50)))},
           "cells": [{"R": [str(a), str(b)], "beta": str(c)} for a, b, c in cells],
           "seconds": int(time.time() - t0), "allPassed": True}
    (HERE / "h2plus-gap-small.witness.json").write_text(json.dumps(q0_stamped(out, "independent", "atomic problem at classical coupling; the producer never reads q0"), indent=1) + "\n")
    print(len(cells), "cells; worst beta", min(c for _, _, c in cells), "seconds", out["seconds"])
