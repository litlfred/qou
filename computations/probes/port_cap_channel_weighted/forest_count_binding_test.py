"""Addendum C: scale-free test of the forest-count binding model F, B_F(A) = eps * (3A - 1).

Preregistered in PREREGISTRATION.md (Addendum C) before this script ran. Exact rationals for the model,
AME2020 binding energies as Decimal from the canonical table loader. Ratios only, so eps never meets data.
"""
from __future__ import annotations

import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
from fractions import Fraction
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
from ame_2020_binding_energies import _binding_mev_exact  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
NUCLIDES = [("H2", 1, 2), ("He4", 2, 4), ("C12", 6, 12), ("O16", 8, 16), ("Ca40", 20, 40),
            ("Fe56", 26, 56), ("Pb208", 82, 208), ("U238", 92, 238)]


def rank(A: int) -> Fraction:
    return Fraction(3 * A - 1)


def main() -> int:
    B = {n: mp.mpf(str(_binding_mev_exact(Z, A))) for n, Z, A in NUCLIDES}
    Ad = {n: A for n, _, A in NUCLIDES}
    rows = []
    for n, _, A in NUCLIDES:
        model = rank(A) / rank(56)
        ame = B[n] / B["Fe56"]
        rel = mp.mpf(model.numerator) / model.denominator / ame - 1
        rows.append({"nuclide": n, "model_ratio_vs_Fe56": f"{model.numerator}/{model.denominator}",
                     "ame_ratio_vs_Fe56": mp.nstr(ame, 12), "model_over_ame_minus_1": mp.nstr(rel, 8)})
        print(f"{n:6s} model {mp.nstr(mp.mpf(model.numerator) / model.denominator, 6)}  AME {mp.nstr(ame, 6):>9s}  rel {mp.nstr(rel, 5)}")
    he_d_model = rank(4) / rank(2)
    he_d_ame = B["He4"] / B["H2"]
    print(f"He4/H2 model {he_d_model} AME {mp.nstr(he_d_ame, 6)}")
    out = {"model": "B_F(A) = eps*(3A-1)", "prereg": "PREREGISTRATION.md Addendum C", "rows": rows,
           "He4_over_H2": {"model": str(he_d_model), "ame": mp.nstr(he_d_ame, 12)}}
    out.update({"q0Anchor": "independent", "q0AnchorReason": "exact rational model against AME ratios; no q0"})
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor=False)
    (HERE / "forest-count-binding.witness.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
