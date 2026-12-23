import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopExistsSmallDefect
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLeToRealLoopEnergy

/-!
# The Möbius energy of a rectifiable loop: `four_add_le`

Archimedean step: T3 `four_add_le`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

theorem four_add_le (hfin : loopEnergy ℓ γ ≠ ∞) {a b c : ℝ} (ha : 0 < a) (hab : a ≤ b) (hbc : b ≤ c) (hc : c < ℓ) :
    4 + (∫ t in (0)..ℓ, ptolemy γ t (t + a) (t + b) (t + c)) / ℓ ^ 3 ≤ (loopEnergy ℓ γ).toReal := by
  have hℓ := h.pos
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨x, hx, hxη, hxε⟩ := h.exists_small_defect hfin (show 0 < ε / 4 by positivity)
    (show 0 < min (2 * a) (min (2 * (ℓ - c)) ℓ) from lt_min (by linarith) (lt_min (by linarith) hℓ))
  have x1 := hxη.trans_le (min_le_left _ _)
  have x2 := hxη.trans_le ((min_le_right _ _).trans (min_le_left _ _))
  have x3 := hxη.trans_le ((min_le_right _ _).trans (min_le_right _ _))
  have := h.le_toReal_loopEnergy hfin (δ := x / 2) (by linarith) (by linarith) (by linarith) hab hbc (by linarith)
  rw [mul_div_cancel₀ _ (two_ne_zero' ℝ)] at this
  have h1 : (∫ t in (0)..ℓ, (x - ‖γ (t + x) - γ t‖)) / (x / 2) ^ 2 ≤ ε := by
    rw [div_le_iff₀ (by positivity)]; nlinarith
  linarith

end IsLoop
end MobiusEnergy
