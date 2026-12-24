import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Nuclear.SiteSpacingPairDensityMean

/-!
# Radial moments of `e^{−r/a}` over `ℝ`: `Mₙ = n!·a^{n+1}`

Transcendental companion of `QOU/Nuclear/SiteSpacingPairDensityMean.lean`. Over `ℝ`, the
moments `Mₙ = ∫₀^∞ rⁿ e^{−r/a} dr` of the pair-folded density have the closed form
`Mₙ = n!·a^{n+1}` (`moment_eq`). In Core, `tower_of_closed_form` and
`moment_two_regular_of_closed_form` turn it into the two hypotheses of `spacing_eq_three_range`,
so over `ℝ` the only premise left for `d = 3a` is the mean-separation Reading.

Archimedean step: T3 `Real.integral_rpow_mul_exp_neg_mul_Ioi` (the Laplace integral of
`t^{s−1}` as `Γ(s)`), in `moment_eq`, the module's one theorem.
-/

namespace QOU.Transcendental.Nuclear.PairDensityMomentsReal

open QOU.Nuclear.SiteSpacingPairDensityMean Real Set

/-- `Mₙ = ∫₀^∞ rⁿ e^{−r/a} dr`. -/
noncomputable def moment (a : ℝ) (n : ℕ) : ℝ :=
  ∫ t in Ioi (0 : ℝ), t ^ ((n : ℝ) + 1 - 1) * Real.exp (-(a⁻¹ * t))

theorem moment_eq {a : ℝ} (ha : 0 < a) (n : ℕ) :
    moment a n = a ^ (n + 1) * (n.factorial : ℝ) := by
  unfold moment
  rw [integral_rpow_mul_exp_neg_mul_Ioi (by positivity) (inv_pos.mpr ha), one_div, inv_inv,
    show ((n : ℝ) + 1) = ((n + 1 : ℕ) : ℝ) by push_cast; ring, Real.rpow_natCast,
    show ((n + 1 : ℕ) : ℝ) = (n : ℝ) + 1 by push_cast; ring, Real.Gamma_nat_eq_factorial]

end QOU.Transcendental.Nuclear.PairDensityMomentsReal
