import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `norm_view`

Archimedean step: T3 `norm_view`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem norm_view {γ : ℝ → E} {t s : ℝ} (hs : γ s ≠ γ t) : ‖view γ t s‖ = ‖γ s - γ t‖⁻¹ := by
  have h1 : ‖γ s - γ t‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 hs)
  rw [view, norm_smul, norm_inv, norm_pow, norm_norm]
  field_simp

end MobiusEnergy
