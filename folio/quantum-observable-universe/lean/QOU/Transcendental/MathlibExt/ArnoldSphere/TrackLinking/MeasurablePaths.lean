import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.DensSymm
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 8 of 23: `measurable_paths`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_paths
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma measurable_paths (a b a' b' : E3) : Measurable fun q : ℝ × ℝ =>
    ‖gauss (P.c a b q.1) (P.c a' b' q.2) (P.w a b q.1) (P.w a' b' q.2)‖ₑ := by
  have p1 : Measurable fun q : ℝ × ℝ => ((a, b), q.1) := by fun_prop
  have p2 : Measurable fun q : ℝ × ℝ => ((a', b'), q.2) := by fun_prop
  have h := measurable_gauss.comp (((P.measC.comp p1).prodMk (P.measC.comp p2)).prodMk
    ((P.measW.comp p1).prodMk (P.measW.comp p2)))
  exact h.enorm

end Track

end MathlibExt.ArnoldSphere
