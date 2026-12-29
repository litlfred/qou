import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.DifferentiableAtStar
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.MulStarSelfOfNorm
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerConstEq
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerMul
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerStar

/-!
# The degree of maps of the 3-torus into the 3-sphere: `isIm_logR`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `isIm_logR`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma isIm_logR {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (h1 : ∀ x, ‖f x‖ = 1) (i : Fin 3) (x : E3) : IsIm (logR f i x) := by
  have hd := hf.differentiable one_ne_zero x
  have := pDer_const_eq (fun y => mul_star_self_of_norm (h1 y)) i x
  rw [pDer_mul hd (differentiableAt_star hd), pDer_star hd] at this
  have h2 := congrArg QuaternionAlgebra.re this
  simp only [Quaternion.re_add, Quaternion.re_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star, Quaternion.re_zero] at h2
  simp only [IsIm, logR, Quaternion.re_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]
  linarith

end QOU.TripleLinking
