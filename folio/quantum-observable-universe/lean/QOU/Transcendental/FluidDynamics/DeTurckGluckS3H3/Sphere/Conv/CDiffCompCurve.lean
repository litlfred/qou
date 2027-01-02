import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffHasFDerivAt
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.RayV

/-!
# Convolutions on the 3-sphere: `comp_curve`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `comp_curve`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

/-- The chain rule along a curve on `S³`. -/
lemma CDiff.comp_curve (h : CDiff 1 V) {c : ℝ → S3} {t : ℝ} {b : T3} (hc : HasDerivAt (fun s => (c s).v) (frame (c t).v b) t) :
    HasDerivAt (fun s => V (c s)) (D V (c t) b) t := by
  have := (h.hasFDerivAt (c t)).comp_hasDerivAt t hc
  refine this.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
  simp only [Function.comp, ray_v]

end QOU.FluidDynamics.S3
