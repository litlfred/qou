import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaCoeffSummable

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 26 of 61: `kroneckerTail_continuousAt`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kroneckerTail_continuousAt
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {q : ℂ}

/-- The tail of `e₀` is continuous at every point of the unit circle. -/
theorem kroneckerTail_continuousAt (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (h1 : ‖A‖ = 1) : ContinuousAt (kroneckerTail q) A := by
  have hq' : 0 < ‖q‖ := norm_pos_iff.2 hq0
  obtain ⟨d, hd1, hd2⟩ := exists_between hq
  obtain ⟨D, hD1, hD2⟩ := exists_between (one_lt_inv₀ hq' |>.2 hq)
  have hD3 : D * ‖q‖ < 1 := by rwa [lt_inv_comm₀ (by linarith) hq', ← one_div, lt_div_iff₀ (by linarith), mul_comm] at hD2
  have hU : IsOpen {z : ℂ | d < ‖z‖ ∧ ‖z‖ < D} :=
    (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
  have hc1 : 0 < d / ‖q‖ - 1 := by rw [sub_pos, one_lt_div hq']; exact hd1
  have hc2 : 0 < 1 - D * ‖q‖ := by linarith
  have hb : ∀ i : ℤ, i ≠ 0 → ∀ z ∈ {z : ℂ | d < ‖z‖ ∧ ‖z‖ < D},
      min (d / ‖q‖ - 1) (1 - D * ‖q‖) ≤ ‖1 - z * q ^ (0 - i)‖ := by
    intro i hi z hz
    rcases lt_or_gt_of_ne hi with h | h
    · refine (min_le_right _ _).trans ?_
      have h3 : ‖q‖ ^ (0 - i) ≤ ‖q‖ := by
        simpa using zpow_le_zpow_right_of_le_one₀ hq' hq.le (show (1 : ℤ) ≤ 0 - i by omega)
      have h4 := norm_sub_norm_le 1 (z * q ^ (0 - i))
      rw [norm_one, norm_mul, norm_zpow] at h4
      have : ‖z‖ * ‖q‖ ^ (0 - i) ≤ D * ‖q‖ := mul_le_mul hz.2.le h3 (by positivity) (by linarith)
      linarith
    · refine (min_le_left _ _).trans ?_
      have h3 : ‖q‖⁻¹ ≤ ‖q‖ ^ (0 - i) := by
        rw [← zpow_neg_one]; exact zpow_le_zpow_right_of_le_one₀ hq' hq.le (by omega)
      have h4 := norm_sub_norm_le (z * q ^ (0 - i)) 1
      rw [norm_one, norm_mul, norm_zpow, norm_sub_rev] at h4
      have : d * ‖q‖⁻¹ ≤ ‖z‖ * ‖q‖ ^ (0 - i) := mul_le_mul hz.1.le h3 (by positivity) (norm_nonneg _)
      rw [div_eq_mul_inv]; linarith
  have hm : 0 < min (d / ‖q‖ - 1) (1 - D * ‖q‖) := lt_min hc1 hc2
  have hs := thetaCoeff_summable hq0 hq one_ne_zero
  simp only [one_zpow, mul_one] at hs
  refine (continuousOn_tsum (u := fun i => ‖thetaCoeff q i‖ * (min (d / ‖q‖ - 1) (1 - D * ‖q‖))⁻¹) (fun i => ?_) (hs.mul_right _)
    fun i z hz => ?_).continuousAt (hU.mem_nhds ⟨by rw [h1]; exact hd2, by rw [h1]; exact hD1⟩)
  · by_cases hi : i = 0
    · simp only [hi, if_true]; exact continuousOn_const
    · simp only [hi, if_false]
      exact continuousOn_const.mul ((continuousOn_const.sub (continuousOn_id.mul continuousOn_const)).inv₀
        fun z hz => norm_pos_iff.1 (hm.trans_le (hb i hi z hz)))
  · split_ifs with hi
    · rw [norm_zero]; positivity
    · rw [norm_mul, norm_inv]
      exact mul_le_mul_of_nonneg_left (inv_anti₀ hm (hb i hi z hz)) (norm_nonneg _)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
