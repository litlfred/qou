import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopContinuous

/-!
# The Möbius energy of a rectifiable loop: `measurable_loopIntegrand`

Archimedean step: T3 `measurable_loopIntegrand`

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
theorem measurable_loopIntegrand : Measurable (Function.uncurry (loopIntegrand ℓ γ)) := by
  have hγ := h.continuous
  have h1 : Continuous fun z : ℝ × ℝ => ‖γ z.2 - γ z.1‖ ^ 2 := by fun_prop
  have h2 : Continuous fun z : ℝ × ℝ => ‖((z.2 - z.1 : ℝ) : AddCircle ℓ)‖ ^ 2 :=
    (((AddCircle.continuous_mk' _).comp (by fun_prop : Continuous fun z : ℝ × ℝ => z.2 - z.1)).norm.pow 2)
  exact (h1.measurable.ennreal_ofReal.inv).sub (h2.measurable.ennreal_ofReal.inv)

end IsLoop
end MobiusEnergy
