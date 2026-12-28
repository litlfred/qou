import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.LintegralOcEq
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 17 of 23: `lintegral_swap_set`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lintegral_swap_set
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma lintegral_swap_set {f : ℝ × ℝ → ℝ≥0∞} (hf : Measurable f) {A B : Set ℝ}
    (hA : MeasurableSet A) (hB : MeasurableSet B) :
    ∫⁻ q in A ×ˢ B, f q.swap = ∫⁻ q in B ×ˢ A, f q := by
  have h1 : MeasurePreserving (Prod.swap : ℝ × ℝ → ℝ × ℝ) volume volume :=
    Measure.measurePreserving_swap
  have h3 := h1.setLIntegral_comp_preimage (hB.prod hA) hf
  rwa [preimage_swap_prod] at h3

variable [IsFiniteMeasure μ]


end Track

end MathlibExt.ArnoldSphere
