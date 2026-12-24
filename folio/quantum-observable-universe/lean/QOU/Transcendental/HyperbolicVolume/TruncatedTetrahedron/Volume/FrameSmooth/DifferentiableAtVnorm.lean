import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGcof
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGdet

/-!
# The frame depends smoothly on the cosines of the angles: `differentiableAt_vnorm`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiableAt_vnorm
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem differentiableAt_vnorm (h : Signs x) (i : Fin 4) :
    DifferentiableAt ℝ (fun x => vnorm x i) x :=
  ((differentiable_gcof i i).differentiableAt.mul differentiable_gdet.differentiableAt).sqrt
    (mul_pos_of_neg_of_neg (h.diag i) h.det).ne'

end QOU.HyperbolicVolume.TruncatedTetrahedron
