#!/usr/bin/env python3
"""Diagnostic for D8: delta-E(28, 50, 82, 126) of the square well at A = 208 across a C range.

No point is chosen; this only tests whether any spin-orbit strength binds 126. mpmath only.
"""
from __future__ import annotations

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import square_well_probe as S  # noqa: E402
import shell_coulomb_attribution_probe as P  # noqa: E402
from mpmath import mp  # noqa: E402

if __name__ == "__main__":
    S.ZEROS = S.bessel_zeros()
    hw = P.hbar_omega(208)
    g = mp.mpf(6) / 5 * hw
    for C in ("-0.06", "-0.11", "-0.15", "-0.2", "-0.25", "-0.3"):
        lv = S.well_levels(208, mp.mpf(C))
        print(C, [mp.nstr(S.strutinsky_fast(lv, n, g) / hw, 3) for n in (28, 50, 82, 126)])
