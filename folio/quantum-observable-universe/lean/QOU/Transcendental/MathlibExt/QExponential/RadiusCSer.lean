/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.NormOfScalars

/-!
# The `q`-exponential, step 9 of 28: `radius_cSer`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_cSer
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

/-- On the unit circle the series `∑ xⁿ / (q; q)_n` and `∑ xⁿ / (1 - qⁿ)` have the same radius. -/
theorem radius_cSer (hq1 : ‖q‖ = 1) (hq : ∀ n, q ^ (n + 1) ≠ 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 fun n => (poch q n)⁻¹).radius
      = (FormalMultilinearSeries.ofScalars 𝕜 fun n => (1 - q ^ n)⁻¹).radius := by
  have hu : ∀ n, IsUnit (1 - q ^ (n + 1)) := fun n => (sub_ne_zero.2 (hq n).symm).isUnit
  have hlog := fun n => log_deriv hu n
  have hrec := fun n => nat_mul_inv_poch hu n
  simp only [Ring.inverse_eq_inv'] at hlog hrec
  refine le_antisymm (ENNReal.le_of_forall_nnreal_lt fun r hr => ?_)
    (ENNReal.le_of_forall_nnreal_lt fun r hr => ?_)
  · obtain ⟨r', hr1, hr2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hr
    have hrr : (r : ℝ) < r' := by exact_mod_cast hr1
    have hr'0 : (0 : ℝ) < r' := r.coe_nonneg.trans_lt hrr
    obtain ⟨C, hC, h1⟩ := FormalMultilinearSeries.norm_mul_pow_le_of_lt_radius _ hr2
    simp only [norm_ofScalars] at h1
    have h2 : ∀ n, ‖(poch q n)⁻¹‖ * (r : ℝ) ^ n ≤ C * ((r : ℝ) / r') ^ n := fun n => by
      have h3 : (r : ℝ) ^ n = (r' : ℝ) ^ n * ((r : ℝ) / r') ^ n := by
        rw [← mul_pow, mul_div_cancel₀ _ hr'0.ne']
      rw [h3, ← mul_assoc]
      exact mul_le_mul_of_nonneg_right (h1 n) (by positivity)
    have h3 : (r : ℝ) / r' < 1 := (div_lt_one hr'0).mpr hrr
    have h4 : Summable fun n : ℕ => (n : ℝ) * (C * ((r : ℝ) / r') ^ n) := by
      have := (summable_pow_mul_geometric_of_norm_lt_one 1
        (r := (r : ℝ) / r') (by rwa [Real.norm_of_nonneg (by positivity)])).mul_left C
      refine this.congr fun n => ?_
      rw [pow_one]; ring
    refine FormalMultilinearSeries.le_radius_of_bound _
      ((∑' n : ℕ, (n : ℝ) * (C * ((r : ℝ) / r') ^ n)) * C) fun n => ?_
    rw [norm_ofScalars, ← hlog n, PowerSeries.coeff_mul]
    refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) (by positivity)).trans ?_
    rw [sum_mul]
    have h5 : ∀ p ∈ antidiagonal n, ‖PowerSeries.coeff p.1 (PowerSeries.mk fun n => (n : 𝕜) * (poch q n)⁻¹)
        * PowerSeries.coeff p.2 (dSer q)‖ * (r : ℝ) ^ n ≤ (p.1 : ℝ) * (C * ((r : ℝ) / r') ^ p.1) * C := by
      intro p hp
      rw [dSer, PowerSeries.coeff_mk, PowerSeries.coeff_mk, Ring.inverse_eq_inv', ← mem_antidiagonal.mp hp]
      simp only [norm_mul, norm_pow, norm_neg, norm_one, one_pow, hq1, one_mul, RCLike.norm_natCast]
      have h6 : ‖(poch q p.2)⁻¹‖ * (r : ℝ) ^ p.2 ≤ C := (h2 p.2).trans
        (mul_le_of_le_one_right hC.le (pow_le_one₀ (by positivity) h3.le))
      calc _ = (p.1 : ℝ) * (‖(poch q p.1)⁻¹‖ * (r : ℝ) ^ p.1) * (‖(poch q p.2)⁻¹‖ * (r : ℝ) ^ p.2) := by
              rw [pow_add]; ring
        _ ≤ _ := mul_le_mul (mul_le_mul_of_nonneg_left (h2 p.1) (Nat.cast_nonneg _)) h6
              (by positivity) (by positivity)
    refine (sum_le_sum h5).trans ?_
    rw [← sum_mul, Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    exact mul_le_mul_of_nonneg_right (h4.sum_le_tsum _ fun k _ => by positivity) hC.le
  · have h1 := FormalMultilinearSeries.summable_norm_mul_pow _ hr
    simp only [norm_ofScalars] at h1
    obtain ⟨C, hC⟩ := bounded_of_recursion (a := fun n => ‖(poch q n)⁻¹‖ * (r : ℝ) ^ n)
      (fun n => by positivity) (fun n => by positivity) (by simp) h1 (fun n => by
        have h2 := congrArg norm (hrec n)
        rw [norm_mul, RCLike.norm_natCast] at h2
        rw [← mul_assoc, h2]
        refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) (by positivity)).trans ?_
        rw [sum_mul]
        refine le_of_eq (sum_congr rfl fun p hp => ?_)
        rw [← mem_antidiagonal.mp hp, norm_mul, pow_add]
        ring)
    exact FormalMultilinearSeries.le_radius_of_bound _ C fun n => by
      rw [norm_ofScalars]; exact hC n

end MathlibExt.QExponential
