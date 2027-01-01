import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.LintegralCcLe
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 10 of 23: `measurable_part`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_part
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)

lemma measurable_part (S T : ℝ) (R : Set (ℝ × ℝ)) :
    Measurable fun p : Ω × Ω => ∫⁻ q in R, ‖Q.dens P S T p q‖ₑ :=
  Measurable.lintegral_prod_right' (f := fun r : (Ω × Ω) × ℝ × ℝ => ‖Q.dens P S T r.1 r.2‖ₑ)
    (Q.measurable_dens P S T).enorm

end Track

end MathlibExt.ArnoldSphere
