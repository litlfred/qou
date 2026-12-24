import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtCoshL

/-!
# The frame depends smoothly on the cosines of the angles: `continuousAt_expNeg`

A step of `FrameSmooth.lean`.

Archimedean step: T3 continuousAt_expNeg
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem continuousAt_expNeg (h : Signs x) (i j : Fin 4) :
    ContinuousAt (fun x => expNeg x i j) x :=
  have hc := (differentiableAt_coshL h i j).continuousAt
  hc.sub (((hc.pow 2).sub continuousAt_const).sqrt)

end QOU.HyperbolicVolume.TruncatedTetrahedron
