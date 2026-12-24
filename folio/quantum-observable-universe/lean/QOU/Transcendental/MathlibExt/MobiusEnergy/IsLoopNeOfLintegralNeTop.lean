import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLintegralEqTop
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopLintegralInner

/-!
# The Möbius energy of a rectifiable loop: `ne_of_lintegral_ne_top`

Archimedean step: T3 `ne_of_lintegral_ne_top`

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
/-- At a point that the curve passes once, the condition for the inner integral to be finite. -/
theorem ne_of_lintegral_ne_top {t : ℝ} (ht : ∫⁻ s in Ioc 0 ℓ, loopIntegrand ℓ γ t s ≠ ∞) {s : ℝ}
    (hs : s ∈ Ioo t (t + ℓ)) : γ s ≠ γ t := by
  intro e
  rw [h.lintegral_inner t] at ht
  obtain ⟨δ, hδ, h1, h2⟩ : ∃ δ, 0 < δ ∧ 2 * δ < s - t ∧ 2 * δ < t + ℓ - s := by
    have a1 := sub_pos.2 hs.1
    have a2 := sub_pos.2 hs.2
    refine ⟨min (s - t) (t + ℓ - s) / 3, by positivity, ?_, ?_⟩
    · linarith [min_le_left (s - t) (t + ℓ - s)]
    · linarith [min_le_right (s - t) (t + ℓ - s)]
  refine ht (top_le_iff.1 ?_)
  rw [← h.lintegral_eq_top (t := t) (a := s - δ) (b := s + δ) hδ (by linarith) (by linarith) (by linarith)
    ⟨by linarith, by linarith⟩ e]
  exact lintegral_mono_set (Ioc_subset_Ioc (by linarith) (by linarith))

end IsLoop
end MobiusEnergy
