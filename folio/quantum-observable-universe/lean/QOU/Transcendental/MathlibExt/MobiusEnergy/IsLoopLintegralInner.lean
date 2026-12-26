import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `lintegral_inner`

Archimedean step: T3 `lintegral_inner`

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
theorem lintegral_inner (t : ℝ) :
    ∫⁻ s in Ioc 0 ℓ, loopIntegrand ℓ γ t s = ∫⁻ s in Ioc t (t + ℓ), loopIntegrand ℓ γ t s := by
  have hper : Function.Periodic (loopIntegrand ℓ γ t) ℓ := fun s => by
    rw [loopIntegrand, h.periodic, add_sub_right_comm, AddCircle.coe_add, AddCircle.coe_period ℓ, add_zero,
      loopIntegrand]
  have := (isAddFundamentalDomain_Ioc h.pos 0).setLIntegral_eq (isAddFundamentalDomain_Ioc h.pos t)
    (loopIntegrand ℓ γ t) (hper.map_vadd_zmultiples)
  rwa [zero_add] at this

end IsLoop
end MobiusEnergy
