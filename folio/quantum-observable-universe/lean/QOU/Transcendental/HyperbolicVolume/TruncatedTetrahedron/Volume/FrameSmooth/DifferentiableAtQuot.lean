import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The frame depends smoothly on the cosines of the angles: `differentiableAt_quot`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiableAt_quot
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem differentiableAt_quot {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedField F]
    [NormedAlgebra ℝ F] {f g : E → F} {e : E} (hf : DifferentiableAt ℝ f e)
    (hg : DifferentiableAt ℝ g e) (h : g e ≠ 0) : DifferentiableAt ℝ (fun x => f x / g x) e := by
  simp only [div_eq_mul_inv]
  exact hf.mul (hg.inv h)

end QOU.HyperbolicVolume.TruncatedTetrahedron
