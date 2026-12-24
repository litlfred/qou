import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtQuot
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtVnorm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGcof
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGdet

/-!
# The frame depends smoothly on the cosines of the angles: `differentiableAt_coshL`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiableAt_coshL
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem differentiableAt_coshL (h : Signs x) (i j : Fin 4) :
    DifferentiableAt ℝ (fun x => coshL x i j) x := by
  have h1 := differentiable_gdet.differentiableAt (x := x) |>.neg.mul
    (differentiable_gcof i j).differentiableAt
  have h2 := (differentiableAt_vnorm h i).fun_mul (differentiableAt_vnorm h j)
  have h3 := differentiableAt_quot h1 h2 (mul_pos (vnorm_pos h.diag h.det i) (vnorm_pos h.diag h.det j)).ne'
  exact h3

end QOU.HyperbolicVolume.TruncatedTetrahedron
