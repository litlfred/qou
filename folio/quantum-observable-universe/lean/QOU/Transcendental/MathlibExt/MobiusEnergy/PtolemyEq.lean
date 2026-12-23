import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormViewSub

/-!
# The Möbius energy of a rectifiable loop: `ptolemy_eq`

Archimedean step: T3 `ptolemy_eq`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem ptolemy_eq {γ : ℝ → E} {t x y z : ℝ} (hx : γ x ≠ γ t) (hy : γ y ≠ γ t) (hz : γ z ≠ γ t) :
    ptolemy γ t x y z = (‖view γ t x - view γ t y‖ + ‖view γ t y - view γ t z‖ - ‖view γ t x - view γ t z‖)
      * (‖γ x - γ t‖ * ‖γ y - γ t‖ * ‖γ z - γ t‖) := by
  have h1 := norm_ne_zero_iff.2 (sub_ne_zero.2 hx)
  have h2 := norm_ne_zero_iff.2 (sub_ne_zero.2 hy)
  have h3 := norm_ne_zero_iff.2 (sub_ne_zero.2 hz)
  rw [norm_view_sub hx hy, norm_view_sub hy hz, norm_view_sub hx hz, ptolemy]
  field_simp

end MobiusEnergy
