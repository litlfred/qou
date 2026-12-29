import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.MeasurableLoop
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 5 of 23: `measurable_loopV`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_loopV
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma measurable_loopV (S : ℝ) : Measurable fun q : Ω × ℝ => Q.loopV P S q.1 q.2 :=
  Measurable.ite (measurableSet_le measurable_snd measurable_const)
    (Q.measV.comp measurable_flow) (P.measW.comp (Q.measurable_ends S))

end Track

end MathlibExt.ArnoldSphere
