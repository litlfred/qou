import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The frame depends smoothly on the cosines of the angles: `differentiable_gdet`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiable_gdet
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem differentiable_gdet : Differentiable ℝ fun x : Fin 6 → ℝ => gdet x := by
  unfold gdet; fun_prop

end QOU.HyperbolicVolume.TruncatedTetrahedron
