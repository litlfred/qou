import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `norm_view_sub`

Archimedean step: T3 `norm_view_sub`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem norm_view_sub {γ : ℝ → E} {t s s' : ℝ} (h : γ s ≠ γ t) (h' : γ s' ≠ γ t) :
    ‖view γ t s - view γ t s'‖ = ‖γ s - γ s'‖ / (‖γ s - γ t‖ * ‖γ s' - γ t‖) := by
  have := dist_div_norm_sq_smul (sub_ne_zero.2 h) (sub_ne_zero.2 h') 1
  rw [dist_eq_norm, dist_eq_norm, sub_sub_sub_cancel_right] at this
  rw [view, view]
  simp only [one_div, inv_pow, one_pow] at this
  rw [this, inv_mul_eq_div]

end MobiusEnergy
