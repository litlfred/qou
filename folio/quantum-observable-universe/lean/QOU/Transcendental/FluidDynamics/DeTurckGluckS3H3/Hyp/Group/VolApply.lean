import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.Structure

/-!
# Hyperbolic 3-space as a group: `vol_apply`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group`.

Archimedean step: T2 `vol_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup

namespace QOU.FluidDynamics.H3

lemma vol_apply {s : Set H3} (hs : MeasurableSet s) :
    vol s = ∫⁻ p : ℂ × ℝ, (coords '' s).indicator (fun p => ENNReal.ofReal ((p.2 ^ 3)⁻¹)) p := by
  have he := isOpenEmbedding_coords.measurableEmbedding
  have hm := he.measurableSet_image.2 hs
  rw [vol, he.comap_apply, coordVol, withDensity_apply _ hm, lintegral_indicator hm]; rfl

end QOU.FluidDynamics.H3
