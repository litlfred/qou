import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGcof

/-!
# The frame depends smoothly on the cosines of the angles: `differentiableAt_coordA`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiableAt_coordA
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem differentiableAt_coordA (h : Signs x) : DifferentiableAt ℝ (fun x => coordA x) x := by
  have h1 : DifferentiableAt ℝ (fun x : Fin 6 → ℝ => x 2 + x 3 * x 4) x := by fun_prop
  exact h1.add ((differentiable_gcof 3 3).differentiableAt.neg.sqrt (neg_pos.2 (h.diag 3)).ne')

end QOU.HyperbolicVolume.TruncatedTetrahedron
