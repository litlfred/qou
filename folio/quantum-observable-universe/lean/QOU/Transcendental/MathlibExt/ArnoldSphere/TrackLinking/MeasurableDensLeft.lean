import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.MeasurablePart
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 11 of 23: `measurable_dens_left`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_dens_left
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma measurable_dens_left (S T : ℝ) (p : Ω × Ω) : Measurable fun q => ‖Q.dens P S T p q‖ₑ :=
  ((Q.measurable_dens P S T).comp (measurable_prodMk_left (x := p))).enorm

/-- Gauss's integral of the point `ω`, moving with its velocity, against a short path. -/
noncomputable def seg (a b : E3) (ω : Ω) : ℝ≥0∞ :=
  ∫⁻ t in Ioc (0 : ℝ) 1, ‖gauss (Q.X ω) (P.c a b t) (Q.v ω) (P.w a b t)‖ₑ

end Track

end MathlibExt.ArnoldSphere
