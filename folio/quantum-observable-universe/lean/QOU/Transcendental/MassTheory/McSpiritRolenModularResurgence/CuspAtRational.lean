import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational.HalfIntegralCuspFormNormModular

/-!
# A half-integral weight cusp form at a cusp `-d/c`

`HalfIntegralCuspForm` asks for vanishing at `i∞` only. `VanishesAtCusps` is the condition at the
other cusps of the source's definition (§2.2). From it: the coefficients are `O(n^k)`, and
`G(t) = f(-d/c + t)` decays in the cones at `0` and has a second expansion there.

Archimedean step: T2 HalfIntegralCuspForm.norm_coeff_le_pow
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The coefficients are `O(n^k)`. -/
theorem HalfIntegralCuspForm.norm_coeff_le_pow (hN : N ≠ 0) (hF : F.VanishesAtCusps) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ n : ℕ, ‖F.a n‖ ≤ K * (n : ℝ) ^ ((m : ℝ) + 1 / 2) := by
  have hk : (0 : ℝ) < (m : ℝ) + 1 / 2 := by positivity
  obtain ⟨C, hC0, hC⟩ := growth_of_cusps (fun z hz => (F.holo hz).differentiableWithinAt) hk.le hN
    (fun γ hγ z hz => F.norm_modular hγ z hz) fun σ => by
      obtain ⟨A, hA⟩ := hF σ 1 one_pos
      exact ⟨A, 1, hA⟩
  refine ⟨C * Real.exp (2 * π), by positivity, fun n => ?_⟩
  rcases Nat.eq_zero_or_pos n with rfl | h0
  · rw [F.a_zero, norm_zero]; positivity
  have hn : (0 : ℝ) < n := by exact_mod_cast h0
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast h0
  have h := norm_coeff_le F.qCoeff (fun z hz => F.hasSum_exp hz) (y := (n : ℝ)⁻¹)
    (M := C * (n : ℝ) ^ ((m : ℝ) + 1 / 2)) (inv_pos.2 hn) (fun z hz => by
      have h1 := hC z (by rw [hz]; exact inv_pos.2 hn)
      rwa [hz, min_eq_right (inv_le_one_of_one_le₀ hn1), Real.inv_rpow hn.le, Real.rpow_neg hn.le,
        inv_inv] at h1) n
  rw [mul_assoc (2 * π), inv_mul_cancel₀ hn.ne', mul_one] at h
  linarith

end QOU.MassTheory.McSpiritRolenModularResurgence
