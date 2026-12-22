import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 1 of 12: `norm_exp_sub_one_le`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_exp_sub_one_le
-/

namespace QOU.KZ.SmallHbar

open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ

section Banach

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- `‖e^x − 1‖ ≤ e^{‖x‖} − 1`. -/
theorem norm_exp_sub_one_le (x : R) : ‖NormedSpace.exp ℝ x - 1‖ ≤ Real.exp ‖x‖ - 1 := by
  have hs := NormedSpace.expSeries_summable' (𝕂 := ℝ) x
  have hr := Real.summable_pow_div_factorial ‖x‖
  have e1 : NormedSpace.exp ℝ x = ∑' n : ℕ, ((n.factorial : ℝ))⁻¹ • x ^ n := by
    rw [NormedSpace.exp_eq_tsum]
  have e2 : Real.exp ‖x‖ = ∑' n : ℕ, ((n.factorial : ℝ))⁻¹ • ‖x‖ ^ n := by
    rw [Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum]
  rw [e1, e2, hs.tsum_eq_zero_add,
    (NormedSpace.expSeries_summable' (𝕂 := ℝ) ‖x‖).tsum_eq_zero_add]
  simp only [pow_zero, Nat.factorial_zero, Nat.cast_one, inv_one, one_smul, add_sub_cancel_left]
  have hs1 : Summable fun n : ℕ => ‖((n + 1).factorial : ℝ)⁻¹ • x ^ (n + 1)‖ :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun n => by
      rw [norm_smul, Real.norm_eq_abs, abs_inv, Nat.abs_cast]
      calc ((n + 1).factorial : ℝ)⁻¹ * ‖x ^ (n + 1)‖ ≤ ((n + 1).factorial : ℝ)⁻¹ * ‖x‖ ^ (n + 1) :=
            by gcongr; exact norm_pow_le' x n.succ_pos
        _ = ‖x‖ ^ (n + 1) / (n + 1).factorial := by rw [div_eq_inv_mul])
      ((summable_nat_add_iff 1).2 hr)
  refine (norm_tsum_le_tsum_norm hs1).trans (hs1.tsum_le_tsum (fun n => ?_)
    ((NormedSpace.expSeries_summable' (𝕂 := ℝ) ‖x‖).comp_injective (add_left_injective 1)))
  simp only [smul_eq_mul]
  rw [norm_smul, Real.norm_eq_abs, abs_inv, Nat.abs_cast]
  gcongr
  exact norm_pow_le' x n.succ_pos
end Banach
end QOU.KZ.SmallHbar
