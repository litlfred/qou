import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic

/-!
# The resolvent is bounded on the powers of `q`

Archimedean step: T1 exists_norm_resolvent_le
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Finset

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- Let `|q| > 1` and let `M` be invertible. If `Rₙ` is a left inverse of `qⁿ - M` for every `n`,
then the `Rₙ` are bounded: for large `n` the term `qⁿ` dominates, for `n → -∞` the term `M`. -/
theorem exists_norm_resolvent_le {q : ℂ} (hq : 1 < ‖q‖) (M : Aˣ) {R : ℤ → A}
    (hR : ∀ n : ℤ, R n * (q ^ n • (1 : A) - M) = 1) : ∃ C, ∀ n, ‖R n‖ ≤ C := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  have hlim : ∀ c : ℝ, ∀ᶠ n : ℕ in Filter.atTop, ‖q‖⁻¹ ^ n * c < 1 / 2 := fun c => by
    have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (inv_nonneg.2 (norm_nonneg q))
      (inv_lt_one_of_one_lt₀ hq)).mul_const c
    rw [zero_mul] at h
    exact h.eventually (gt_mem_nhds one_half_pos)
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1
    ((hlim ‖(M : A)‖).and (hlim ‖((M⁻¹ : Aˣ) : A)‖))
  have hRM : ∀ n, R n * M = q ^ n • R n - 1 := fun n => by
    have h := hR n
    rw [mul_sub, mul_smul_comm, mul_one] at h
    rw [← h]; abel
  refine ⟨2 * ‖(1 : A)‖ + 2 * ‖(1 : A)‖ * ‖((M⁻¹ : Aˣ) : A)‖ +
    ∑ n ∈ Icc (-(N : ℤ)) N, ‖R n‖, fun n => ?_⟩
  have h1 : 0 ≤ 2 * ‖(1 : A)‖ := by positivity
  have h2 : 0 ≤ 2 * ‖(1 : A)‖ * ‖((M⁻¹ : Aˣ) : A)‖ := by positivity
  have h3 : 0 ≤ ∑ n ∈ Icc (-(N : ℤ)) N, ‖R n‖ := sum_nonneg fun _ _ => norm_nonneg _
  by_cases hn : n ∈ Icc (-(N : ℤ)) N
  · have := single_le_sum (f := fun n => ‖R n‖) (fun _ _ => norm_nonneg _) hn
    linarith
  · rw [mem_Icc, not_and_or, not_le, not_le] at hn
    rcases hn with hn | hn
    · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = -(m : ℤ) := ⟨n.natAbs, by omega⟩
      have hm := (hN m (by omega)).2
      have hz : ‖q ^ (-(m : ℤ))‖ = ‖q‖⁻¹ ^ m := by
        rw [norm_zpow, zpow_neg, zpow_natCast, inv_pow]
      have h4 : R (-m) = (q ^ (-(m : ℤ)) • R (-m) - 1) * ((M⁻¹ : Aˣ) : A) := by
        rw [← hRM, mul_assoc, Units.mul_inv, mul_one]
      have h5 : ‖R (-m)‖ ≤ (‖q‖⁻¹ ^ m * ‖R (-m)‖ + ‖(1 : A)‖) * ‖((M⁻¹ : Aˣ) : A)‖ := by
        conv_lhs => rw [h4]
        refine (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
        refine (norm_sub_le _ _).trans (add_le_add_right ?_ _)
        rw [norm_smul, hz]
      nlinarith [norm_nonneg (R (-m))]
    · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = (m : ℤ) := ⟨n.natAbs, by omega⟩
      have hm := (hN m (by omega)).1
      have hz : ‖(q ^ (m : ℤ))⁻¹‖ = ‖q‖⁻¹ ^ m := by
        rw [norm_inv, norm_zpow, zpow_natCast, inv_pow]
      have h4 : R m = (q ^ (m : ℤ))⁻¹ • (R m * M + 1) := by
        rw [hRM, sub_add_cancel, inv_smul_smul₀ (zpow_ne_zero _ hq0)]
      have h5 : ‖R m‖ ≤ ‖q‖⁻¹ ^ m * (‖R m‖ * ‖(M : A)‖ + ‖(1 : A)‖) := by
        conv_lhs => rw [h4]
        rw [norm_smul, hz]
        exact mul_le_mul_of_nonneg_left
          ((norm_add_le _ _).trans (add_le_add_right (norm_mul_le _ _) _)) (by positivity)
      have h6 : ‖q‖⁻¹ ^ m ≤ 1 := pow_le_one₀ (by positivity) (inv_le_one_of_one_le₀ hq.le)
      nlinarith [norm_nonneg (R m), norm_nonneg (1 : A),
        mul_le_mul_of_nonneg_right h6 (norm_nonneg (1 : A))]

end MathlibExt.QDiffSummation
