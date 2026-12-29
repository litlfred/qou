import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.HalfIntegralCuspFormRayAddRayEq

/-!
# The Eichler integral near a cusp, as a mean of ray integrals: `HalfIntegralCuspForm.summable_b`

A step of `EichlerRay`.

Archimedean step: T2 HalfIntegralCuspForm.summable_b
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The order from which the coefficient series converge. -/
theorem HalfIntegralCuspForm.summable_b (hF : F.VanishesAtCusps) (hN : N ≠ 0) (γ : SL2Z) :
    Summable fun n : ℕ => ‖F.b γ n‖ / (n : ℝ) ^ (m + 2 + 1) := by
  obtain ⟨K, hK, h⟩ := F.norm_coeff_le_pow hN hF
  have hs : Summable fun n : ℕ => ‖F.C₀ γ‖ * K * (1 / (n : ℝ) ^ 2) :=
    (Real.summable_one_div_nat_pow.2 one_lt_two).mul_left _
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) hs
  rcases Nat.eq_zero_or_pos n with rfl | h0
  · simp
  have hn : (1 : ℝ) ≤ n := by exact_mod_cast h0
  have e1 : ‖F.b γ n‖ = ‖F.C₀ γ‖ * ‖F.a n‖ := by
    rw [HalfIntegralCuspForm.b, norm_mul, norm_mul, show (2 * π * I * n * (γ.a / γ.c) : ℂ) =
      2 * π * I * n * ((γ.a / γ.c : ℝ) : ℂ) by push_cast; rfl, norm_qexp]; simp
  have e2 : (n : ℝ) ^ ((m : ℝ) + 1 / 2) ≤ (n : ℝ) ^ (m + 1) := by
    rw [← Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le hn (by push_cast; linarith)
  rw [e1, div_le_iff₀ (by positivity), show m + 2 + 1 = 2 + (m + 1) by ring, pow_add]
  calc _ ≤ ‖F.C₀ γ‖ * (K * (n : ℝ) ^ (m + 1)) := by gcongr; exact (h n).trans (by gcongr)
    _ = _ := by field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
