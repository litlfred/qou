import QOU.Transcendental.Nuclear.CosineParametrisationUnfalsifiable
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `CosineParametrisationUnfalsifiable`, step 2 of 3: `ck_residual_dominates_cos_departure`

Split from `QOU.Transcendental.Nuclear.CosineParametrisationUnfalsifiable` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ck_residual_dominates_cos_departure
-/

set_option autoImplicit false


namespace QOU.QBeta

open Real


/-- **The `c_k` residual dominates it by two orders of magnitude.** With the
physical phase and the measured residual `r ≥ 7e-5` that the ladder must absorb,
the cosine's entire signature is at most `r/100`.

This is the file's point: the `c_k` tower is not correcting a cosine, it is
correcting a quadratic — and it would be the same tower for any function with
the same second-order behaviour. -/
theorem ck_residual_dominates_cos_departure {θ r : ℝ}
    (hθ : |θ| ≤ 3 / 50) (hr : 7 / 10 ^ 5 ≤ r) :
    100 * |Real.cos θ - (1 - θ ^ 2 / 2)| ≤ r := by
  have h := cos_departure_le hθ
  linarith


end QOU.QBeta
