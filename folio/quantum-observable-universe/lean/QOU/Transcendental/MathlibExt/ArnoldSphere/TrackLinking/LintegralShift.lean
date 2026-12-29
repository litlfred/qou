import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.MeasurableSeg
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 14 of 23: `lintegral_shift`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lintegral_shift
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma lintegral_shift {φ : ℝ → ℝ≥0∞} (hφ : Measurable φ) (T : ℝ) :
    ∫⁻ t in Ioc T (T + 1), φ (t - T) = ∫⁻ t in Ioc (0 : ℝ) 1, φ t := by
  have h2 := (measurePreserving_sub_right volume T).setLIntegral_comp_preimage
    (measurableSet_Ioc (a := (0 : ℝ)) (b := 1)) hφ
  rwa [preimage_sub_const_Ioc, zero_add, add_comm 1 T] at h2

end Track

end MathlibExt.ArnoldSphere
