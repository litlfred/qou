import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs

/-!
# The degree of maps of the 3-torus into the 3-sphere: `differentiableAt_star`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `differentiableAt_star`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma differentiableAt_star {f : E3 → ℍ[ℝ]} {x : E3} (hf : DifferentiableAt ℝ f x) : DifferentiableAt ℝ (fun y => star (f y)) x :=
  conjL.differentiableAt.comp x hf

end QOU.TripleLinking
