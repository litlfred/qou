import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `contDiff_frame`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `contDiff_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma contDiff_frame (n : ℕ∞) (b : T3) : ContDiff ℝ n fun x : E4 => frame x b := by
  refine contDiff_euclidean.2 fun i => ?_
  fin_cases i <;> simp [frame] <;> fun_prop

end QOU.FluidDynamics.S3
