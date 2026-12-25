import QOU.Transcendental.HyperbolicVolume.Milnor
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance

set_option autoImplicit false

/-!
# The shape of an ideal tetrahedron: `exp_sub_exp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Shape`.

Archimedean step: T3 `exp_sub_exp`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- The shape parameter of the ideal tetrahedron with vertices `∞, v₁, v₂, v₃`. -/
noncomputable def shape (v1 v2 v3 : ℂ) : ℂ := (v3 - v1) / (v2 - v1)

theorem exp_sub_exp (a b : ℝ) :
    exp ((a : ℂ) * I) - exp ((b : ℂ) * I) =
      ((2 * Real.sin ((a - b) / 2) : ℝ) : ℂ) * exp ((((a + b) / 2 + π / 2 : ℝ) : ℂ) * I) := by
  have h : ((2 * Real.sin ((a - b) / 2) : ℝ) : ℂ) =
      (exp (-(((a - b) / 2 : ℝ) : ℂ) * I) - exp ((((a - b) / 2 : ℝ) : ℂ) * I)) * I := by
    push_cast [Complex.ofReal_sin]; rw [Complex.sin]; ring
  have hm : exp ((((a + b) / 2 + π / 2 : ℝ) : ℂ) * I) = exp ((((a + b) / 2 : ℝ) : ℂ) * I) * I := by
    rw [show (((a + b) / 2 + π / 2 : ℝ) : ℂ) * I = (((a + b) / 2 : ℝ) : ℂ) * I + π / 2 * I by
      push_cast; ring, Complex.exp_add, exp_pi_div_two_mul_I]
  have ea : exp ((a : ℂ) * I) =
      exp ((((a - b) / 2 : ℝ) : ℂ) * I) * exp ((((a + b) / 2 : ℝ) : ℂ) * I) := by
    rw [← Complex.exp_add]; congr 1; push_cast; ring
  have eb : exp ((b : ℂ) * I) =
      exp (-(((a - b) / 2 : ℝ) : ℂ) * I) * exp ((((a + b) / 2 : ℝ) : ℂ) * I) := by
    rw [← Complex.exp_add]; congr 1; push_cast; ring
  rw [h, hm, ea, eb]
  linear_combination (exp ((((a - b) / 2 : ℝ) : ℂ) * I) - exp (-(((a - b) / 2 : ℝ) : ℂ) * I)) *
    exp ((((a + b) / 2 : ℝ) : ℂ) * I) * Complex.I_mul_I

end QOU.HyperbolicVolume
