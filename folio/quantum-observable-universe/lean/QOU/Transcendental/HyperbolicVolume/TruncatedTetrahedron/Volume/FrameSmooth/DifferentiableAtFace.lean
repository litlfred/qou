import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtCoordA
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtQuot
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtVec
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtVnorm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGcof

/-!
# The frame depends smoothly on the cosines of the angles: `differentiableAt_face`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiableAt_face
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem differentiableAt_face (h : Signs x) (i : Fin 4) :
    DifferentiableAt ℝ (fun x => face x i) x := by
  have hA := differentiableAt_coordA h
  have hA0 := (coordA_pos h.diag h.pos).ne'
  have g := fun j => (differentiable_gcof 3 j).differentiableAt (x := x)
  have f0 : DifferentiableAt ℝ (fun x => face x 0) x := differentiableAt_const _
  have f1 : DifferentiableAt ℝ (fun x => face x 1) x :=
    differentiableAt_vec (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
  have hq : DifferentiableAt ℝ (fun x : Fin 6 → ℝ => 1 - x 4 ^ 2) x := by fun_prop
  have hq' := differentiableAt_quot hq hA hA0
  have f2 : DifferentiableAt ℝ (fun x => face x 2) x :=
    differentiableAt_vec (by fun_prop) hq' hA (by fun_prop)
  have f3 : DifferentiableAt ℝ (fun x => face x 3) x :=
    ((g 3).inv (h.diag 3).ne).smul (((((differentiableAt_vnorm h 3).smul_const _).add
      ((g 0).neg.smul f0)).add ((g 1).neg.smul f1)).add ((g 2).neg.smul f2))
  fin_cases i
  exacts [f0, f1, f2, f3]

end QOU.HyperbolicVolume.TruncatedTetrahedron
