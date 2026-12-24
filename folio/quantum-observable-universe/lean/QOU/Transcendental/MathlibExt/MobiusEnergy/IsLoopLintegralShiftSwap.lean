import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopMeasurableLoopIntegrand

/-!
# The Möbius energy of a rectifiable loop: `lintegral_shift_swap`

Archimedean step: T3 `lintegral_shift_swap`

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
theorem lintegral_shift_swap (κ : ℝ) :
    ∫⁻ x in Ioc 0 κ, ∫⁻ t in Ioc 0 ℓ, loopIntegrand ℓ γ t (t + x)
      = ∫⁻ t in Ioc 0 ℓ, ∫⁻ x in Ioc 0 κ, loopIntegrand ℓ γ t (t + x) := by
  have hg : Measurable fun p : ℝ × ℝ => (p.2, p.2 + p.1) :=
    measurable_snd.prodMk (measurable_snd.add measurable_fst)
  have hm := h.measurable_loopIntegrand.comp hg
  exact lintegral_lintegral_swap (μ := volume.restrict (Ioc 0 κ)) (ν := volume.restrict (Ioc 0 ℓ))
    (f := fun x t => loopIntegrand ℓ γ t (t + x)) hm.aemeasurable

end IsLoop
end MobiusEnergy
