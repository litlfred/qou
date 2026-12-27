import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.MeasurableSegAux
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 13 of 23: `measurable_seg`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_seg
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma measurable_seg (a b : E3) : Measurable (Q.seg P a b) :=
  Measurable.lintegral_prod_right'
    (f := fun r : Ω × ℝ => ‖gauss (Q.X r.1) (P.c a b r.2) (Q.v r.1) (P.w a b r.2)‖ₑ)
    (Q.measurable_seg_aux P a b)

end Track

end MathlibExt.ArnoldSphere
