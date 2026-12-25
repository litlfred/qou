import QOU.SpecialFunctions.QMehlerHeineTerm
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The `₁φ₁` series converges absolutely

The ratio of consecutive coefficients is `-qᵏ / ((1 - qᵏ⁺¹a)(1 - qᵏ⁺¹))`, which tends to `0`.

Archimedean step: T3 summable_coeff
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset Filter Topology

variable {R : Type*} [NormedCommRing R] [CompleteSpace R]

/-- `∑ₖ ‖cₖ‖ Mᵏ` converges for every `M`, where `cₖ` are the coefficients of `₁φ₁(0; qa; q, x)`. -/
theorem summable_coeff {q : R} (hq1 : ‖q‖ < 1) (a : R) {M : ℝ} (hM : 0 ≤ M) :
    Summable fun k => ‖coeff q a k‖ * M ^ k := by
  have hp : Tendsto (fun k => q ^ k) atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq1
  have hinv : ∀ c : R, Tendsto (fun k => Ring.inverse (1 - c * q ^ k)) atTop (𝓝 1) := fun c => by
    have h1 : Tendsto (fun k => 1 - c * q ^ k) atTop (𝓝 ((1 : Rˣ) : R)) := by
      simpa using (tendsto_const_nhds (x := (1 : R))).sub (hp.const_mul c)
    have := (NormedRing.inverse_continuousAt (1 : Rˣ)).tendsto.comp h1
    simpa [Function.comp_def] using this
  have ht : Tendsto (fun k => ‖-(q ^ k) * (Ring.inverse (1 - q * a * q ^ k) *
      Ring.inverse (1 - q * q ^ k))‖ * M) atTop (𝓝 0) := by
    have := ((hp.neg.mul ((hinv (q * a)).mul (hinv q))).norm).mul_const M
    simpa using this
  refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
  filter_upwards [ht.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))] with k hk
  rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity), coeff_succ, pow_succ]
  calc _ ≤ (‖coeff q a k‖ * ‖-(q ^ k) * (Ring.inverse (1 - q * a * q ^ k) *
      Ring.inverse (1 - q * q ^ k))‖) * (M ^ k * M) := by gcongr; exact norm_mul_le _ _
    _ = (‖-(q ^ k) * (Ring.inverse (1 - q * a * q ^ k) *
      Ring.inverse (1 - q * q ^ k))‖ * M) * (‖coeff q a k‖ * M ^ k) := by ring
    _ ≤ _ := by gcongr

end QOU.SpecialFunctions.QMehlerHeine
