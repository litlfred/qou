import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.ContDiffPDer
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.DifferentiableAtStar
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsImLogR
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerComm
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerMul
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerStar
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.StarMulSelfOfNorm

/-!
# The degree of maps of the 3-torus into the 3-sphere: `pDer_logR`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `pDer_logR`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_logR {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (h1 : ∀ x, ‖f x‖ = 1) (k i : Fin 3) (x : E3) :
    pDer (logR f i) k x - pDer (logR f k) i x = logR f k x * logR f i x - logR f i x * logR f k x := by
  have hf1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have hd := hf1.differentiable one_ne_zero x
  have e : ∀ i k, pDer (logR f i) k x = pDer f i x * star (pDer f k x) + pDer (pDer f i) k x * star (f x) := fun i k => by
    rw [← pDer_star hd]
    exact pDer_mul ((contDiff_pDer hf i).differentiable one_ne_zero x) (differentiableAt_star hd) k
  have s : ∀ i k, pDer f i x * star (pDer f k x) = -(logR f i x * logR f k x) := fun i k => by
    have h := isIm_logR hf1 h1 k x
    have h' : star (logR f k x) = -logR f k x := by
      ext <;> simp [show (logR f k x).re = 0 from h]
    rw [← mul_neg, ← h', logR, logR, star_mul, star_star]
    calc _ = pDer f i x * 1 * star (pDer f k x) := by simp
      _ = _ := by rw [← star_mul_self_of_norm (h1 x)]; noncomm_ring
  rw [e, e, pDer_comm hf i k, s, s]; abel

end QOU.TripleLinking
