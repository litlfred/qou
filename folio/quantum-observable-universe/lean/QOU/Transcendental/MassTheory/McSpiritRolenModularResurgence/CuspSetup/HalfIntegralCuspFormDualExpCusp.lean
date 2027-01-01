import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspSetup.HalfIntegralCuspFormCuspFlip

/-!
# The function `G(t) = f(-d/c + t)` and its second expansion: `HalfIntegralCuspForm.dualExp_cusp`

A step of `CuspSetup`.

Archimedean step: T2 HalfIntegralCuspForm.dualExp_cusp
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real
open MathlibExt.SLTwoEntries (det_eq)

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The coefficients of the second expansion. -/
noncomputable def HalfIntegralCuspForm.b (γ : SL2Z) (n : ℕ) : ℂ :=
  F.C₀ γ * (F.a n * exp (2 * π * I * n * (γ.a / γ.c)))

/-- **The second expansion.** -/
theorem HalfIntegralCuspForm.dualExp_cusp {γ : SL2Z} (hγ : γ ∈ Gamma0 N) (hc : γ.c ≠ 0) :
    DualExp (F.at (-(γ.d / γ.c))) ((m : ℝ) - 3 / 2) (2 * π / (γ.c : ℝ) ^ 2) (F.b γ) := by
  have hc' : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
  have hcr : (γ.c : ℝ) ≠ 0 := by exact_mod_cast hc
  refine ⟨by positivity, by simp [HalfIntegralCuspForm.b, F.a_zero], fun ζ h0 h1 => ?_⟩
  rw [F.cusp_flip hγ hc ζ h0 h1]
  have him : 0 < (γ.a / γ.c + exp (invFlip (2 * Real.log |(γ.c : ℝ)|) ζ) : ℂ).im := by
    rw [show (γ.a / γ.c : ℂ) = ((γ.a / γ.c : ℝ) : ℂ) by push_cast; rfl,
      add_im, ofReal_im, zero_add, exp_im]
    refine mul_pos (Real.exp_pos _) (Real.sin_pos_of_pos_of_lt_pi ?_ ?_) <;> simp [invFlip] <;>
        linarith
  refine ((F.hasSum_exp him).mul_left (F.C₀ γ)).congr_fun fun n => ?_
  rw [HalfIntegralCuspForm.b, mul_assoc (F.C₀ γ), mul_assoc (F.a n), ← exp_add]
  congr 3
  rw [exp_flip hc, exp_neg]
  have := exp_ne_zero ζ
  push_cast
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
