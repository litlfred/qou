import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.ContDiffPDer
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.DifferentiableAtStar
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsImLogL
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.MulStarSelfOfNorm
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerComm
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerMul
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerStar

/-!
# The degree of maps of the 3-torus into the 3-sphere: `pDer_logL`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `pDer_logL`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_logL {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (h1 : ∀ x, ‖f x‖ = 1) (k i : Fin 3) (x : E3) :
    pDer (logL f i) k x - pDer (logL f k) i x = logL f i x * logL f k x - logL f k x * logL f i x := by
  have hf1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have hd := hf1.differentiable one_ne_zero x
  have e : ∀ i k, pDer (logL f i) k x = star (f x) * pDer (pDer f i) k x + star (pDer f k x) * pDer f i x := fun i k => by
    rw [← pDer_star hd]
    exact pDer_mul (differentiableAt_star hd) ((contDiff_pDer hf i).differentiable one_ne_zero x) k
  have s : ∀ i k, star (pDer f k x) * pDer f i x = -(logL f k x * logL f i x) := fun i k => by
    have h := isIm_logL hf1 h1 k x
    have h' : star (logL f k x) = -logL f k x := by
      ext <;> simp [show (logL f k x).re = 0 from h]
    rw [← neg_mul, ← h', logL, logL, star_mul, star_star]
    calc _ = star (pDer f k x) * 1 * pDer f i x := by simp
      _ = _ := by rw [← mul_star_self_of_norm (h1 x)]; noncomm_ring
  rw [e, e, pDer_comm hf i k, s, s]; abel

end QOU.TripleLinking
