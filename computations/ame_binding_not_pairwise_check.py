#!/usr/bin/env python3
"""Check the light-nuclear binding table for the hypothesis of `ame_not_isPairwise`.

lean-ref: qou:QOU.MassTheory.AmeBindingNotPairwise.ame_not_isPairwise
data-ref: qou.library.ame-2020.h-2
data-ref: qou.library.ame-2020.h-3
data-ref: qou.library.ame-2020.he-3

The Lean theorem is symbolic: a UNIFORM binding table (every pair `e2`, every
triple `t`) with a triple excess `t != 3*e2` is not pairwise-additive. Which
numbers fill the table is a question about data, so it is answered here and not
in Lean (req:content-lifecycle#no-measured-values-in-proofs; bean qou-fjpw (b)).

The table is the isospin-averaged one the binding model uses (one uniform pair
value, no pp/pn/nn split; see `PairwiseCumulantVanishing.BindingMap.b3`):

    e2 = B(2H),   t = (B(3H) + B(3He)) / 2,   b3 = t - 3*e2.

Values are read from library/ame-2020/values.json (binding_energy_keV and its
standard uncertainty), in exact rational arithmetic. The uncertainty of b3 is
propagated in quadrature, treating the three inputs as independent; AME
correlations are ignored, which cannot matter at a margin of about 10^6 sigma.
The gate compares squares, b3^2 > 25 * var(b3), so no square root is taken.

    python3 computations/ame_binding_not_pairwise_check.py          # report
    python3 computations/ame_binding_not_pairwise_check.py --json   # machine-readable

Exit 0 when the hypothesis t != 3*e2 holds (b3 differs from 0 by more than
5 standard uncertainties), 1 otherwise. The printed sigma and z are rounded for
display only; the gate is exact.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
VALUES = ROOT / "library" / "ame-2020" / "values.json"
SIGMA_GATE = 5


def main() -> int:
    v = json.loads(VALUES.read_text(encoding="utf-8"))

    def b(key: str) -> tuple[Fraction, Fraction]:
        return Fraction(v[key]["binding_energy_keV"]), Fraction(v[key]["binding_energy_unc_keV"])

    def dec(x: Fraction, places: int = 6) -> str:
        sign, x = ("-" if x < 0 else ""), abs(x)
        n = round(x * 10**places)
        return f"{sign}{n // 10**places}.{n % 10**places:0{places}d}"

    (e2, se2), (t3h, st3h), (t3he, st3he) = b("h-2"), b("h-3"), b("he-3")
    t = (t3h + t3he) / 2
    b3 = t - 3 * e2
    var = (st3h / 2) ** 2 + (st3he / 2) ** 2 + (3 * se2) ** 2
    holds = b3 * b3 > SIGMA_GATE**2 * var
    sigma_disp = float(var) ** 0.5  # display only
    z_disp = abs(float(b3)) / sigma_disp  # display only
    out = {
        "source": str(VALUES.relative_to(ROOT)),
        "lean": "qou:QOU.MassTheory.AmeBindingNotPairwise.ame_not_isPairwise",
        "hypothesis": "t != 3*e2 (triple excess of a uniform table)",
        "e2_keV": dec(e2),
        "t_keV": dec(t),
        "b3_keV": dec(b3),
        "b3_var_keV2": str(var),
        "b3_unc_keV_display": f"{sigma_disp:.6f}",
        "b3_over_sigma_display": f"{z_disp:.1f}",
        "hypothesis_holds": holds,
        "per_nucleus_b3_keV": {"3H": dec(t3h - 3 * e2), "3He": dec(t3he - 3 * e2)},
    }
    if "--json" in sys.argv:
        print(json.dumps(out, indent=2))
    else:
        print(f"e2 = B(2H)              = {dec(e2)} keV")
        print(f"t  = (B(3H)+B(3He))/2   = {dec(t)} keV")
        print(f"b3 = t - 3 e2           = {dec(b3)} keV  (+/- {sigma_disp:.6f}, {z_disp:.1f} sigma)")
        print(f"hypothesis t != 3 e2 of ame_not_isPairwise: {'HOLDS' if holds else 'NOT ESTABLISHED'}")
    return 0 if holds else 1


if __name__ == "__main__":
    sys.exit(main())
