import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# Poles and growth of the `q`-Borel transform of the square: `summable_realTheta`

A step of `Poles`.

Archimedean step: T2 summable_realTheta
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

/-- `θ_b(x) = Σ_n b^(-n(n-1)/2) xⁿ` for a real base `b > 1`. -/
noncomputable def realTheta (b x : ℝ) : ℝ := ∑' n : ℤ, b ^ (-(n * (n - 1) / 2)) * x ^ n

/-- **Definition 4.10**: `q`-exponential growth of order `k` at infinity in `U`. -/
def HasQExpGrowth (q : ℂ) (U : Set ℂ) (φ : ℂ → ℂ) (k : ℝ) : Prop :=
  ∀ ρ > 0, ∃ C > 0, ∃ A > 0, ∀ ξ ∈ U, ξ ≠ 0 → (∀ χ ∉ U, ρ ≤ ‖1 - χ / ξ‖) →
    ‖φ ξ‖ < C * realTheta (‖q‖ ^ (1 / k)) (A * ‖ξ‖)

theorem summable_realTheta {b x : ℝ} (hb : 1 < b) (hx : 0 < x) :
    Summable fun n : ℤ => b ^ (-(n * (n - 1) / 2)) * x ^ n := by
  have hb0 : 0 < b := by linarith
  have h := (QPochhammerTheta.jacobiThetaTerm_summable (t := ((x * b : ℝ) : ℂ)) (q :=
      ((b⁻¹ : ℝ) : ℂ))
    (Complex.ofReal_ne_zero.2 (by positivity)) (Complex.ofReal_ne_zero.2 (by positivity))
    (by
      rw [Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      exact inv_lt_one_of_one_lt₀ hb)).norm
  refine h.congr fun n => ?_
  have half_exp : -(n * (n - 1) / 2) = -tri (n - 1) := by rw [tri]; congr 2; ring
  rw [QPochhammerTheta.norm_jacobiThetaTerm, Complex.norm_real, Complex.norm_real,
    Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity), half_exp,
    QOU.Core.QPochhammerThetaTerm.tri_sub_one, neg_sub, zpow_sub₀ hb0.ne', mul_zpow, inv_zpow]
  ring

end MathlibExt.TwoLevel
