import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.LinkingEq
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 3 of 23: `measurable_pair`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_pair
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma measurable_pair : Measurable Q.pair := by
  have h := measurable_gauss.comp (((Q.measX.comp measurable_fst).prodMk
    (Q.measX.comp measurable_snd)).prodMk ((Q.measV.comp measurable_fst).prodMk
      (Q.measV.comp measurable_snd)) : Measurable fun p : Ω × Ω =>
        ((Q.X p.1, Q.X p.2), (Q.v p.1, Q.v p.2)))
  exact h

end Track

end MathlibExt.ArnoldSphere
