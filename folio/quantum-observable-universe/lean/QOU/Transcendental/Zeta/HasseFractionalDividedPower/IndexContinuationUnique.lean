import QOU.Transcendental.Zeta.HasseFractionalDividedPower.CbinomMulBeta

/-!
# `HasseFractionalDividedPower`, step 5 of 8: `indexContinuation_unique`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseFractionalDividedPower.lean`.

Archimedean step: T3 indexContinuation_unique
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- **Index continuation is unique (Bohr–Mollerup).** Any positive, log-convex `f` on `(0, ∞)`
with `f(y+1) = y f(y)` and `f(1) = 1` is `Γ`. So the denominators `a!` of the divided powers
`γ_a` have exactly one log-convex continuation in the index, and `γ_a` is determined. This is
Mathlib's `Real.eq_Gamma_of_log_convex`, restated as the single archimedean input. -/
theorem indexContinuation_unique {f : ℝ → ℝ} (hf_conv : ConvexOn ℝ (Ioi 0) (Real.log ∘ f))
    (hf_feq : ∀ {y : ℝ}, 0 < y → f (y + 1) = y * f y) (hf_pos : ∀ {y : ℝ}, 0 < y → 0 < f y)
    (hf_one : f 1 = 1) : EqOn f Real.Gamma (Ioi 0) :=
  Real.eq_Gamma_of_log_convex hf_conv hf_feq hf_pos hf_one

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
