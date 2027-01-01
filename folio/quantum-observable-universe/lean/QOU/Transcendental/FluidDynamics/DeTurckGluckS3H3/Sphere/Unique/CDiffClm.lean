import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `clm`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `clm`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma CDiff.clm {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {V : S3 → E} {n : ℕ∞} (h : CDiff n V) (L : E →L[ℝ] F) :
    CDiff n fun y => L (V y) := L.contDiff.comp_contDiffOn h

end QOU.FluidDynamics.S3
