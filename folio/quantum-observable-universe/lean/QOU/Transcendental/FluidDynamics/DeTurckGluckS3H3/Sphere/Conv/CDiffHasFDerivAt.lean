import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.VNe

/-!
# Convolutions on the 3-sphere: `hasFDerivAt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `hasFDerivAt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

lemma CDiff.hasFDerivAt (h : CDiff 1 V) (x : S3) : HasFDerivAt (fun x => V (ray x)) (fderiv ℝ (fun x => V (ray x)) x.v) x.v :=
  ((h.differentiableOn (by simp)).differentiableAt (isOpen_compl_singleton.mem_nhds x.v_ne_zero)).hasFDerivAt

end QOU.FluidDynamics.S3
