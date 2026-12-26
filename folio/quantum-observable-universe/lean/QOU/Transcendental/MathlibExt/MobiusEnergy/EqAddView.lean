import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `eq_add_view`

Archimedean step: T3 `eq_add_view`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem eq_add_view {γ : ℝ → E} {t s : ℝ} (hs : γ s ≠ γ t) :
    γ s = γ t + (‖view γ t s‖ ^ 2)⁻¹ • view γ t s := by
  have h1 : ‖γ s - γ t‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 hs)
  rw [view, norm_smul, smul_smul, norm_inv, norm_pow, norm_norm,
    show ((‖γ s - γ t‖ ^ 2)⁻¹ * ‖γ s - γ t‖) ^ 2 = (‖γ s - γ t‖ ^ 2)⁻¹ by field_simp, inv_inv,
    mul_inv_cancel₀ (pow_ne_zero 2 h1), one_smul, add_sub_cancel]

end MobiusEnergy
