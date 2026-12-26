import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound

/-!
# `GaroufalidisWheelerConnection`, step 10 of 111: `cCoef_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 cCoef_bound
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

/-- `cCoef q k` grows at most linearly in `k`. -/
theorem cCoef_bound (hq : ‖q‖ < 1) : ∃ K : ℝ, 0 ≤ K ∧ ∀ k, ‖cCoef q k‖ ≤ K * (k + 1) := by
  have cCoef_eq : ∀ (q : ℂ) (k : ℕ), cCoef q k =
      ∑ x ∈ antidiagonal k, (qPoch q x.1)⁻¹ * (qPoch q x.2)⁻¹ := by
    intro q k
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (qPoch q a)⁻¹ * (qPoch q b)⁻¹)]
    refine sum_congr rfl fun i _ => ?_
    rw [← prod_one_sub_mul_pow, ← prod_one_sub_mul_pow, one_div, mul_inv]; rfl
  obtain ⟨K, h1, hK⟩ := exists_inv_bound hq
  have h0 : 0 ≤ K := by linarith
  refine ⟨K * K, by positivity, fun k => ?_⟩
  rw [cCoef_eq]
  refine (norm_sum_le _ _).trans ?_
  refine (sum_le_card_nsmul _ _ (K * K) fun x _ => ?_).trans ?_
  · rw [norm_mul]; exact mul_le_mul (hK _) (hK _) (norm_nonneg _) h0
  · rw [Finset.Nat.card_antidiagonal, nsmul_eq_mul]; push_cast; linarith

end QOU.QCalculus.GaroufalidisWheelerConnection
