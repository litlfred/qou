import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffClm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffD
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffSum

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `curl`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `curl`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma CDiff.curl {V : S3 → T3} {m n : ℕ∞} (h : CDiff n V) (hmn : m + 1 ≤ n) : CDiff m (curl V) := by
  have : S3.curl V = fun y => ∑ a, crossL (bas a) (S3.D V y (bas a)) - (2 : ℝ) • V y := funext (curl_eq V)
  rw [this]
  exact (CDiff.sum fun a => (h.D hmn (bas a)).clm (crossL (bas a))).sub
    ((h.mono (le_self_add.trans hmn)).clm ((2 : ℝ) • ContinuousLinearMap.id ℝ T3))

end QOU.FluidDynamics.S3
