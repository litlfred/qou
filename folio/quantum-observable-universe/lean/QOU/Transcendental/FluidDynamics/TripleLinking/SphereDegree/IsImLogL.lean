import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.DifferentiableAtStar
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerConstEq
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerMul
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerStar
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.StarMulSelfOfNorm

/-!
# The degree of maps of the 3-torus into the 3-sphere: `isIm_logL`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `isIm_logL`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma isIm_logL {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (h1 : ∀ x, ‖f x‖ = 1) (i : Fin 3) (x : E3) : IsIm (logL f i x) := by
  have hd := hf.differentiable one_ne_zero x
  have := pDer_const_eq (fun y => star_mul_self_of_norm (h1 y)) i x
  rw [pDer_mul (differentiableAt_star hd) hd, pDer_star hd] at this
  exact isIm_of_star (isRegular_of_ne_zero two_ne_zero) this

end QOU.TripleLinking
