import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Nuclear.SiteSpacingPairDensityMean

/-!
# Radial moments of `e^{−r/a}` over `ℝ`: `Mₙ = n!·a^{n+1}`

Transcendental companion of `QOU/Nuclear/SiteSpacingPairDensityMean.lean`. Over `ℝ`, the
moments `Mₙ = ∫₀^∞ rⁿ e^{−r/a} dr` of the pair-folded density satisfy the divided-power tower
`IsExpMomentTower a M`, and `M₂ = 2a³ ≠ 0` is regular. These are the two hypotheses of
`spacing_eq_three_range`, so over `ℝ` the only premise left for `d = 3a` is the mean-separation
Reading.

Archimedean step: T3 `Real.integral_rpow_mul_exp_neg_mul_Ioi` (the Laplace integral of
`t^{s−1}` as `Γ(s)`), used once in `moment_eq`; the rest is `Γ(n+1) = n!`.
-/

namespace QOU.Transcendental.Nuclear.PairDensityMomentsReal

open QOU.Nuclear.SiteSpacingPairDensityMean Real Set

/-- `Mₙ = ∫₀^∞ rⁿ e^{−r/a} dr`. -/
noncomputable def moment (a : ℝ) (n : ℕ) : ℝ :=
  ∫ t in Ioi (0 : ℝ), t ^ ((n : ℝ) + 1 - 1) * Real.exp (-(a⁻¹ * t))

theorem moment_eq {a : ℝ} (ha : 0 < a) (n : ℕ) : moment a n = a ^ (n + 1) * (n.factorial : ℝ) := by
  unfold moment
  rw [integral_rpow_mul_exp_neg_mul_Ioi (by positivity) (inv_pos.mpr ha), one_div, inv_inv,
    show ((n : ℝ) + 1) = ((n + 1 : ℕ) : ℝ) by push_cast; ring, Real.rpow_natCast,
    show ((n + 1 : ℕ) : ℝ) = (n : ℝ) + 1 by push_cast; ring, Real.Gamma_nat_eq_factorial]

theorem tower {a : ℝ} (ha : 0 < a) : IsExpMomentTower a (moment a) := by
  intro n
  rw [moment_eq ha, moment_eq ha, Nat.factorial_succ]
  push_cast
  ring

theorem moment_two_regular {a : ℝ} (ha : 0 < a) : IsRegular (moment a 2) := by
  apply isRegular_of_ne_zero
  rw [moment_eq ha]
  positivity

end QOU.Transcendental.Nuclear.PairDensityMomentsReal
