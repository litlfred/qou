import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.LogREq
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.StarMulSelfOfNorm

/-!
# The degree of maps of the 3-torus into the 3-sphere: `volPull_eq_logR`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `volPull_eq_logR`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma volPull_eq_logR {f : E3 → ℍ[ℝ]} (x : E3) (h1 : ‖f x‖ = 1) : volPull f x = vol3 (logR f 0 x) (logR f 1 x) (logR f 2 x) := by
  rw [logR_eq f 0 x h1, logR_eq f 1 x h1, logR_eq f 2 x h1]
  have := vol3_conj (g := star (f x)) (by rw [star_star]; exact star_mul_self_of_norm h1) (logL f 0 x) (logL f 1 x) (logL f 2 x)
  rw [star_star] at this
  exact this.symm

end QOU.TripleLinking
