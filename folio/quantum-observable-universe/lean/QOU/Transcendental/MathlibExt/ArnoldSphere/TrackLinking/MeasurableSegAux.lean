import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.MeasurableDensLeft
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 12 of 23: `measurable_seg_aux`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_seg_aux
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma measurable_seg_aux (a b : E3) :
    Measurable fun r : Ω × ℝ => ‖gauss (Q.X r.1) (P.c a b r.2) (Q.v r.1) (P.w a b r.2)‖ₑ := by
  have p2 : Measurable fun r : Ω × ℝ => ((a, b), r.2) := by fun_prop
  have h := measurable_gauss.comp (((Q.measX.comp measurable_fst).prodMk
    (P.measC.comp p2)).prodMk ((Q.measV.comp measurable_fst).prodMk (P.measW.comp p2)))
  exact h.enorm

end Track

end MathlibExt.ArnoldSphere
