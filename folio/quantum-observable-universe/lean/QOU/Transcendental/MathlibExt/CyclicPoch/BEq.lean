import QOU.Transcendental.MathlibExt.CyclicPoch.Defs

/-!
# `B` as a full sum away from `0`

Archimedean step: T3 B_eq
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex Finset

/-- For `s ≠ 0`, `B s = Σ_{k=1}^N ((k + s - N)/N) ψ (s + k)`, where `ψ u = -(2πi/N) qᵘ/(1 - qᵘ)`. -/
theorem B_eq {N : ℕ} (hN : N ≠ 0) {s : ℂ} (hs : s ≠ 0) :
    B N s = ∑ k ∈ range N, ((k + 1 + s - N) / N) * (-(2 * Real.pi * I / N) * cexp (2 * Real.pi * I / N * (s + (k + 1))) /
      (1 - cexp (2 * Real.pi * I / N * (s + (k + 1))))) := by
  obtain ⟨M, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hN
  have hN' : ((M + 1 : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have h1 : cexp (2 * Real.pi * I / (M + 1 : ℕ) * (s + (M + 1))) = Q (M + 1) s := by
    rw [mul_add, exp_add, show 2 * Real.pi * I / ((M + 1 : ℕ) : ℂ) * (M + 1) = 2 * Real.pi * I by
      rw [← Nat.cast_succ, div_mul_cancel₀ _ hN'], exp_two_pi_mul_I, mul_one, Q]
  rw [B, sum_range_succ, Nat.succ_eq_add_one, h1, Nat.add_sub_cancel, sub_eq_add_neg]
  congr 1
  rw [dslope_of_ne _ hs, slope_def_field, Q, Q]
  simp only [mul_zero, exp_zero, sub_self, sub_zero]
  push_cast at hN' ⊢
  rw [div_div_eq_mul_div]
  field_simp
  ring

end QOU.MathlibExt.CyclicPoch
