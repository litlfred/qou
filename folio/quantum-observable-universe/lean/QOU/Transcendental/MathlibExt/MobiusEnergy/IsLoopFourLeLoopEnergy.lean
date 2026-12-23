import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.PtolemyNonneg
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopFourAddLe

/-!
# The Möbius energy of a rectifiable loop: `four_le_loopEnergy`

Archimedean step: T3 `four_le_loopEnergy`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsLoop
variable {ℓ : ℝ} {γ : ℝ → E} (h : IsLoop ℓ γ)
include h

/-- **Every rectifiable loop has Möbius energy at least `4`** (Bryson–Freedman–He–Wang, Theorem A). -/
theorem four_le_loopEnergy : 4 ≤ loopEnergy ℓ γ := by
  by_cases hfin : loopEnergy ℓ γ = ∞
  · rw [hfin]; exact le_top
  have hℓ := h.pos
  have h1 := h.four_add_le hfin (a := ℓ / 2) (b := ℓ / 2) (c := ℓ / 2) (by linarith) le_rfl le_rfl (by linarith)
  have h2 : 0 ≤ ∫ t in (0)..ℓ, ptolemy γ t (t + ℓ / 2) (t + ℓ / 2) (t + ℓ / 2) :=
    intervalIntegral.integral_nonneg hℓ.le fun t _ => ptolemy_nonneg γ _ _ _ _
  have h3 : (4 : ℝ) ≤ (loopEnergy ℓ γ).toReal := by
    have : 0 ≤ (∫ t in (0)..ℓ, ptolemy γ t (t + ℓ / 2) (t + ℓ / 2) (t + ℓ / 2)) / ℓ ^ 3 := by positivity
    linarith
  have h4 := (ENNReal.ofReal_le_iff_le_toReal hfin).2 h3
  simpa using h4

end IsLoop
end MobiusEnergy
