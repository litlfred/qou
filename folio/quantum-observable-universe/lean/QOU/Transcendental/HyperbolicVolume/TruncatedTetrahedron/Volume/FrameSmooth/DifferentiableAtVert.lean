import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtFace
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtVnorm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGcof

/-!
# The frame depends smoothly on the cosines of the angles: `differentiableAt_vert`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiableAt_vert
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem differentiableAt_vert (h : Signs x) (i : Fin 4) :
    DifferentiableAt ℝ (fun x => vert x i) x := by
  have g := fun j => ((differentiable_gcof i j).differentiableAt (x := x)).smul
    (differentiableAt_face h j)
  exact ((differentiableAt_vnorm h i).inv (vnorm_pos h.diag h.det i).ne').smul
    ((((g 0).add (g 1)).add (g 2)).add (g 3))

end QOU.HyperbolicVolume.TruncatedTetrahedron
