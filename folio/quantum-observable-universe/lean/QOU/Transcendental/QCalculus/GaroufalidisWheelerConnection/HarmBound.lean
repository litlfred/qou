import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 65 of 111: `harm_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 harm_bound
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {q : ℂ}

/-- `harm q k` grows at most linearly in `k`. -/
theorem harm_bound (hq : ‖q‖ < 1) : ∃ C : ℝ, 0 ≤ C ∧ ∀ k : ℕ, ‖harm q k‖ ≤ C * k := by
  have harm_succ : ∀ (q : ℂ) (k : ℕ),
      harm q (k + 1) = harm q k + (1 + q ^ (k + 1)) / (1 - q ^ (k + 1)) :=
    fun q k => sum_Icc_succ_top (by omega) _
  have h1 : 0 < 1 - ‖q‖ := by linarith
  refine ⟨2 * (1 - ‖q‖)⁻¹, by positivity, fun k => ?_⟩
  induction k with
  | zero => simp [harm]
  | succ k ih =>
    rw [harm_succ]
    have h3 : ‖q‖ ^ (k + 1) ≤ ‖q‖ := pow_le_of_le_one (norm_nonneg _) hq.le (by omega)
    have h2 : 1 - ‖q‖ ≤ ‖1 - q ^ (k + 1)‖ := by
      have := norm_sub_norm_le (1 : ℂ) (q ^ (k + 1))
      rw [norm_one, norm_pow] at this; linarith
    have h4 : ‖1 + q ^ (k + 1)‖ ≤ 2 := by
      have := norm_add_le (1 : ℂ) (q ^ (k + 1))
      rw [norm_one, norm_pow] at this; linarith
    have h5 : ‖(1 + q ^ (k + 1)) / (1 - q ^ (k + 1))‖ ≤ 2 * (1 - ‖q‖)⁻¹ := by
      rw [norm_div, div_eq_mul_inv]
      exact mul_le_mul h4 (inv_anti₀ h1 h2) (by positivity) zero_le_two
    refine (norm_add_le _ _).trans ((add_le_add ih h5).trans (le_of_eq ?_))
    push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerConnection
