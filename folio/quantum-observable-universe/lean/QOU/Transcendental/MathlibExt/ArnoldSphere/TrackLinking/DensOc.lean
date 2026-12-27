import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.LintegralShift
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 15 of 23: `dens_oc`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dens_oc
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma dens_oc {S T : ℝ} (x y : Ω) {s t : ℝ} (hs : s ≤ S) (ht : T < t) :
    Q.dens P S T (x, y) (s, t) = gauss (Q.X (G.g s x))
      (P.c (Q.X (G.g T y)) (Q.X y) (t - T)) (Q.v (G.g s x))
      (P.w (Q.X (G.g T y)) (Q.X y) (t - T)) := by
  rw [dens, loop, loop, loopV, loopV, if_pos hs, if_pos hs, if_neg (not_le.2 ht),
    if_neg (not_le.2 ht)]

end Track

end MathlibExt.ArnoldSphere
