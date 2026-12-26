import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopContinuous
import QOU.Transcendental.MathlibExt.MobiusEnergy.LintegralInvEqTop
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLeLintegralShift
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLintegralShiftLe
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLintegralShiftSwap

/-!
# The Möbius energy of a rectifiable loop: `exists_small_defect`

Archimedean step: T3 `exists_small_defect`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

omit [InnerProductSpace ℝ E] in
/-- **Finite energy makes chords long on average**, along a sequence of scales tending to `0`. -/
theorem exists_small_defect (hfin : loopEnergy ℓ γ ≠ ∞) {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    ∃ x, 0 < x ∧ x < η ∧ ∫ t in (0)..ℓ, (x - ‖γ (t + x) - γ t‖) < ε * x ^ 2 := by
  by_contra hcon
  push_neg at hcon
  have hℓ := h.pos
  have hγ := h.continuous
  obtain ⟨κ, hκ, hκη, hκℓ⟩ : ∃ κ, 0 < κ ∧ κ < η ∧ κ ≤ ℓ / 2 :=
    ⟨min (η / 2) (ℓ / 2), by positivity, (min_le_left _ _).trans_lt (by linarith), min_le_right _ _⟩
  refine hfin (top_le_iff.1 ?_)
  rw [← lintegral_inv_eq_top hε hκ]
  refine (setLIntegral_mono' measurableSet_Ioc fun x hx =>
    h.le_lintegral_shift hx.1 (hx.2.trans hκℓ) (hcon x hx.1 (hx.2.trans_lt hκη))).trans ?_
  rw [h.lintegral_shift_swap κ]
  exact lintegral_mono fun t => h.lintegral_shift_le t (by linarith)

end IsLoop
end MobiusEnergy
