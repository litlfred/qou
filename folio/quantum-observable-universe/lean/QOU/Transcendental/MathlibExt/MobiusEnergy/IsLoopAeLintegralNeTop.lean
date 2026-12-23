import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopMeasurableLoopIntegrand

/-!
# The Möbius energy of a rectifiable loop: `ae_lintegral_ne_top`

Archimedean step: T3 `ae_lintegral_ne_top`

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
theorem ae_lintegral_ne_top (hfin : loopEnergy ℓ γ ≠ ∞) :
    ∀ᵐ t ∂volume.restrict (Ioc 0 ℓ), ∫⁻ s in Ioc 0 ℓ, loopIntegrand ℓ γ t s ≠ ∞ :=
  (ae_lt_top h.measurable_loopIntegrand.lintegral_prod_right' hfin).mono fun _ h => h.ne

end IsLoop
end MobiusEnergy
