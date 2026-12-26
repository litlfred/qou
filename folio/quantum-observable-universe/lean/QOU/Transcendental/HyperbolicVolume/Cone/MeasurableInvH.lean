import QOU.Transcendental.HyperbolicVolume.Cone.VolImageOfInverse

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `measurable_invH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `measurable_invH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem measurable_invH : Measurable invH := by
  refine H3.isOpenEmbedding_coords.measurableEmbedding.measurable_comp_iff.1 ?_
  show Measurable (fun p => inv3 (H3.coords p))
  exact measurable_inv3.comp H3.isOpenEmbedding_coords.measurableEmbedding.measurable

end QOU.HyperbolicVolume
