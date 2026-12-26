import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtCoshL

/-!
# The frame depends smoothly on the cosines of the angles: `differentiableAt_expNeg`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiableAt_expNeg
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem differentiableAt_expNeg (h : Signs x) {i j : Fin 4} (hij : i ≠ j) (h1 : x (ev i j) ^ 2 < 1) :
    DifferentiableAt ℝ (fun x => expNeg x i j) x := by
  refine (differentiableAt_coshL h i j).sub ((((differentiableAt_coshL h i j).pow 2).sub_const 1).sqrt
    ?_)
  show coshL x i j ^ 2 - 1 ≠ 0
  rw [coshL_sq_sub_one h.diag h.det hij]
  exact (div_pos (mul_pos (neg_pos.2 h.det) (sub_pos.2 h1))
    (mul_pos_of_neg_of_neg (h.diag i) (h.diag j))).ne'

end QOU.HyperbolicVolume.TruncatedTetrahedron
