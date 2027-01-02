#!/usr/bin/env python3
"""
two_filtration_bridge_small_cases.py — comparison table for
`rem:two-filtration-bridge-small-cases`.

The two-filtration bridge conjecture predicts an iterated-integral depth

    d_II(λ) = 2   if λ is self-conjugate (λ = λ'),
    d_II(λ) = 3   if (λ, λ') form a chiral pair (λ ≠ λ').

This script sets the prediction beside the classical volume and Chern–Simons
(CS) invariant of a small knot chosen for each cell. No map from cells to knots
is defined, so the table is a comparison and not a check of the conjecture.

Depth of the two invariants. Vol(K) and CS(K) both have depth at most 2:
CS + i·Vol of a hyperbolic knot is one value of the Rogers dilogarithm on the
extended Bloch group [neumann2004], and the CS value of a torus knot is a
rational multiple of π² = −(iπ)², a product of two depth-1 periods. So neither
invariant can witness depth 3.

  λ = (2,2), n = 4  (figure-8 4₁, amphichiral):
      Vol(4₁) = 2·Cl₂(π/3) ≠ 0, CS(4₁) = 0. A non-zero depth-2 period, in
      agreement with the prediction 2.

  chiral pair (3)+(1,1,1), n = 3  (trefoil 3₁, a torus knot):
      Vol(3₁) = 0, CS(3₁) = −π²/6. The only non-zero period has depth 2, so
      the predicted 3 has no witness.

  λ = (2,1), n = 3  (self-conjugate standard rep): no witness.

Refs:
  [thurston1978]  Vol(4₁) = 2·Cl₂(π/3), the figure-8 volume.
  [neumann2004]   the extended Bloch group and the complexified volume.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — substrate bridge (mpmath precision + witness_base)

from mpmath import mp, mpf, pi, clsin, fabs  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

# Canonical compute precision (so runtime mp.dps matches the witness's
# recorded precisionMetadata.compute_dps — module level, since the constants
# below are evaluated at import time).
set_compute_dps()

# Canonical minimal-volume hyperbolic-knot constant: Vol(4₁) = 2·Cl₂(π/3).
VOL_4_1 = 2 * clsin(2, pi / 3)
CS_3_1 = -(pi ** 2) / 6            # Chern–Simons invariant of the trefoil
VOL_3_1 = mpf(0)                   # trefoil is a torus knot (non-hyperbolic)
CS_4_1 = mpf(0)                    # figure-8 is amphichiral ⇒ CS ≡ 0 (mod π²)

ZERO_TOL = mpf("1e-40")


# Vol and CS are both dilogarithm values (or products of two depth-1 periods).
INVARIANT_DEPTH = 2


def witnessed_depth(vol, cs) -> int | None:
    """Depth of the non-zero periods among Vol and CS; None if both vanish."""
    if fabs(vol) > ZERO_TOL or fabs(cs) > ZERO_TOL:
        return INVARIANT_DEPTH
    return None


def main() -> None:
    wb = WitnessBuilder("two-filtration-bridge-small-cases", engine="mpmath")
    wb.set_description(
        "Comparison table for rem:two-filtration-bridge-small-cases. Sets the "
        "depth predicted by the bridge conjecture beside the classical Vol and "
        "CS invariants of a knot chosen for each cell. Both invariants have "
        "depth 2, so the figure-8 row agrees with the prediction 2 and the "
        "trefoil row gives no evidence for the prediction 3."
    )

    # Bridge prediction: self-conjugate λ=λ' ⇒ 2 ; chiral pair λ≠λ' ⇒ 3.
    cases = [
        # (label, n, self_conjugate, knot, vol, cs, predicted)
        ("lambda=(2,2) n=4 figure-8 4_1", 4, True, "4_1", VOL_4_1, CS_4_1, 2),
        ("chiral pair (3)+(1,1,1) n=3 trefoil 3_1", 3, False, "3_1", VOL_3_1, CS_3_1, 3),
    ]

    rows = []
    for label, n, self_conj, knot, vol, cs, predicted in cases:
        witnessed = witnessed_depth(vol, cs)
        rows.append({
            "case": label,
            "n": n,
            "self_conjugate": self_conj,
            "knot": knot,
            "vol": mp.nstr(vol, 12),
            "vol_nonzero": bool(fabs(vol) > ZERO_TOL),
            "cs_over_pi2": mp.nstr(cs / (pi ** 2), 12),
            "cs_nonzero": bool(fabs(cs) > ZERO_TOL),
            "witnessed_depth": witnessed,
            "d_II_predicted": predicted,
            "prediction_witnessed": witnessed == predicted,
        })

    wb.add_data("bridge_comparison_n_le_4", {"rows": rows})
    wb.add_data("structural_row", {
        "case": "lambda=(2,1) n=3 self-conjugate standard rep",
        "d_II_predicted": 2,
        "note": "no witness: no hyperbolic 3-strand knot has (2,1) alone as dominant cell",
    })

    # Cross-check the canonical Vol(4₁) value used to anchor q₀ elsewhere.
    wb.add_assertion(
        "vol_4_1_equals_2_Cl2_pi3",
        computed=VOL_4_1,
        expected=str(_NI.VOL_4_1_10DP),
        tolerance="1e-09",
        source="Vol(4₁) = 2·Cl₂(π/3) (thurston1978); anchors m_μ/m_e = Vol(4₁)/ℏ_q²",
    )
    wb.add_assertion(
        "trefoil_CS_equals_neg_pi2_over_6",
        computed=CS_3_1 / (pi ** 2),
        expected=mpf(-1) / 6,
        tolerance="1e-12",
        source="CS(3₁) = −π²/6 (standard trefoil Chern–Simons invariant)",
    )

    wb.save({
        "q0Anchor": "independent",
        "q0AnchorReason": "classical figure-8 Cl_2(pi/3) volume and trefoil Chern-Simons depth comparison; never reads q0",
    })
    print("two-filtration bridge (n≤4): prediction beside knot periods.")
    for row in rows:
        print(f"  {row['knot']}: Vol={'≠0' if row['vol_nonzero'] else '0'} "
              f"CS={'≠0' if row['cs_nonzero'] else '0'} "
              f"depth of the period {row['witnessed_depth']}, predicted {row['d_II_predicted']}: "
              f"{'agrees' if row['prediction_witnessed'] else 'no witness'}")


if __name__ == "__main__":
    main()
