import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `ofReal_integral_le`

Archimedean step: T3 `ofReal_integral_le`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

theorem ofReal_integral_le {α : Type*} [MeasurableSpace α] {μ : Measure α} {f : α → ℝ} (hf : Integrable f μ) :
    ENNReal.ofReal (∫ x, f x ∂μ) ≤ ∫⁻ x, ENNReal.ofReal (f x) ∂μ := by
  have h1 : ∫ x, f x ∂μ ≤ ∫ x, max (f x) 0 ∂μ := integral_mono hf hf.pos_part fun x => le_max_left _ _
  refine (ENNReal.ofReal_le_ofReal h1).trans ?_
  rw [ofReal_integral_eq_lintegral_ofReal hf.pos_part (.of_forall fun x => le_max_right _ _)]
  exact lintegral_mono fun x => by rw [ENNReal.ofReal_max, ENNReal.ofReal_zero]; simp

end MobiusEnergy
