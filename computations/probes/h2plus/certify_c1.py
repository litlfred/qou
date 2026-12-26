#!/usr/bin/env python3
"""C1 of the certified H2+ chain (issue 14736): proved rational intervals for U(R) at sample R.

Exact rational arithmetic only (see certified_separated.py for every inequality used). The output
is a list of rational intervals [U_lo, U_hi] with a proof that U(R) lies inside, plus the 3D
Rayleigh-Ritz upper bound of certified_ritz.py at R = 2 as an independent cross-check.
Comparison values (Bates-Ledsham-Stewart) are read from h2plus-inputs.json, never used inside.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from certified_separated import certify_U  # noqa: E402
from certified_ritz import matrices, ritz_upper_bracket  # noqa: E402

SAMPLES = [F(1), F(3, 2), F(2), F(5, 2), F(3), F(4), F(5)]
B = None  # radial exponent chosen per p inside f_sign


def dec(x, digits=18):
    """Exact decimal string of floor(x * 10^digits) / 10^digits (for display only)."""
    s = -1 if x < 0 else 1
    n = abs(x.numerator) * 10 ** digits // x.denominator
    return ("-" if s < 0 else "") + f"{n // 10 ** digits}.{n % 10 ** digits:0{digits}d}"


def main():
    t0 = time.time()
    rows = []
    for R in SAMPLES:
        # wide starting bracket for p* (proved by the sign certificates inside certify_U)
        Ulo, Uhi, plo, phi = certify_U(R, F(1, 2), F(6), B, steps=200)
        rows.append({"R": str(R), "U_lo": f"{Ulo.numerator}/{Ulo.denominator}",
                     "U_hi": f"{Uhi.numerator}/{Uhi.denominator}",
                     "U_lo_dec": dec(Ulo), "U_hi_dec": dec(Uhi, 18), "width_dec": dec(Uhi - Ulo, 20)})
        print(R, dec(Ulo), dec(Uhi), dec(Uhi - Ulo, 20), flush=True)
    H, S = matrices(2, F(3, 2), 8, 4)
    rlo, rhi = ritz_upper_bracket(H, S, F(-12, 10), F(-11, 10), 40)
    ritz = rhi + F(1, 2)
    inp = json.loads((HERE / "h2plus-inputs.json").read_text())
    lit = F(inp["literature_check"]["U"])
    r2 = next(r for r in rows if r["R"] == "2")
    lo2, hi2 = F(r2["U_lo"]), F(r2["U_hi"])
    out = {
        "computation": "h2plus-certified-c1", "issue": 14736, "arithmetic": "exact rational (fractions.Fraction)",
        "method": "certified_separated.py: separated 1D problems; Rayleigh-Ritz inertia below, diagonal-tail Schur complement above; f(p) strictly decreasing",
        "rows": rows,
        "ritz3d_upper_R2": {"U_hi": f"{ritz.numerator}/{ritz.denominator}", "dec": dec(ritz), "basis": "I=8, J=4, a=3/2"},
        "assertions": [
            {"name": "ritz3d_upper_consistent_with_interval", "passed": bool(lo2 < ritz)},
            {"name": "literature_value_inside_R2_interval_to_its_13_digits",
             "passed": bool(lo2 - F(1, 10 ** 13) <= lit <= hi2 + F(1, 10 ** 13))},
            {"name": "every_width_below_1e-10", "passed": all(F(r["U_hi"]) - F(r["U_lo"]) < F(1, 10 ** 10) for r in rows)},
        ],
        "durationMs": int(1000 * (time.time() - t0)),
        "reproduce": "python3 -u computations/probes/h2plus/certify_c1.py",
    }
    out["allPassed"] = all(a["passed"] for a in out["assertions"])
    from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
    (HERE / "h2plus-certified-c1.witness.json").write_text(
        json.dumps(
            q0_stamped(
                out,
                "independent",
                reason="reads no value of q0: certified Born-Oppenheimer H2+ separated/Ritz rational intervals in atomic units",
            ),
            indent=2,
        )
        + "\n"
    )
    print(json.dumps(out["assertions"]), out["allPassed"])


if __name__ == "__main__":
    main()
