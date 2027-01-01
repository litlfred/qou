import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousArg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs

/-!
# Cutoff functions at the identity of the 3-sphere: `arg_one_nhds`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `arg_one_nhds`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma arg_one_nhds (n : ℕ) : ∀ᶠ z in 𝓝 (1 : S3), arg n z < 0 := by
  have : arg n 1 < 0 := by simp [arg, re, one_v]
  exact (continuous_arg n).continuousAt.eventually_lt continuousAt_const this

end QOU.FluidDynamics.S3
