import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `frame_frame`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `frame_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The commutator of two frame vectors. -/
lemma frame_frame (y : E4) (a b : T3) : frame (frame y a) b - frame (frame y b) a = frame y ((2 : ℝ) • cross a b) := by
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [frame, cross_apply3] <;> ring

end QOU.FluidDynamics.S3
