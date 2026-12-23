import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLintegralInner

/-!
# The Möbius energy of a rectifiable loop: `lintegral_shift_le`

Archimedean step: T3 `lintegral_shift_le`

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
theorem lintegral_shift_le (t : ℝ) {κ : ℝ} (hκ : κ ≤ ℓ) :
    ∫⁻ x in Ioc 0 κ, loopIntegrand ℓ γ t (t + x) ≤ ∫⁻ s in Ioc 0 ℓ, loopIntegrand ℓ γ t s := by
  rw [h.lintegral_inner t]
  have := (measurePreserving_add_left volume t).setLIntegral_comp_preimage_emb
    (measurableEmbedding_addLeft t) (loopIntegrand ℓ γ t) (Ioc t (t + κ))
  rw [preimage_const_add_Ioc, sub_self, add_sub_cancel_left] at this
  rw [this]
  exact lintegral_mono_set (Ioc_subset_Ioc_right (by linarith))

end IsLoop
end MobiusEnergy
