import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.MeasurableLoopV
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 6 of 23: `measurable_dens`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_dens
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma measurable_dens (S T : ℝ) :
    Measurable fun r : (Ω × Ω) × ℝ × ℝ => Q.dens P S T r.1 r.2 := by
  have p1 : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (r.1.1, r.2.1) := by fun_prop
  have p2 : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (r.1.2, r.2.2) := by fun_prop
  have h := measurable_gauss.comp ((((Q.measurable_loop P S).comp p1).prodMk
    ((Q.measurable_loop P T).comp p2)).prodMk (((Q.measurable_loopV P S).comp p1).prodMk
      ((Q.measurable_loopV P T).comp p2)))
  exact h

end Track

end MathlibExt.ArnoldSphere
