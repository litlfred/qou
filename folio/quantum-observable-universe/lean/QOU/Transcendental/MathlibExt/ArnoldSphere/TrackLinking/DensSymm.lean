import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.MeasurableDens
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 7 of 23: `dens_symm`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dens_symm
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma dens_symm (S T : ℝ) (p : Ω × Ω) (q : ℝ × ℝ) : Q.dens P S T p q = Q.dens P T S p.swap q.swap := by
  unfold dens; rw [gauss_symm]; rfl

end Track

end MathlibExt.ArnoldSphere
