import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.MulStarSelfOfNorm
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.PDerMul
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.StarMulSelfOfNorm

/-!
# The degree of maps of the 3-torus into the 3-sphere: `volPull_mul`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `volPull_mul`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma volPull_mul {f g : E3 → ℍ[ℝ]} {x : E3} (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) (hf1 : ‖f x‖ = 1) (hg1 : ‖g x‖ = 1) :
    volPull (fun y => f y * g y) x = vol3 (logL f 0 x + logR g 0 x) (logL f 1 x + logR g 1 x) (logL f 2 x + logR g 2 x) := by
  have e : ∀ i, logL (fun y => f y * g y) i x = star (g x) * (logL f i x + logR g i x) * g x := fun i => by
    simp only [logL, logR, pDer_mul hf hg, star_mul]
    calc _ = star (g x) * (star (f x) * f x) * pDer g i x + star (g x) * star (f x) * pDer f i x * g x := by noncomm_ring
      _ = star (g x) * pDer g i x * (star (g x) * g x) + star (g x) * star (f x) * pDer f i x * g x := by
        rw [star_mul_self_of_norm hf1, star_mul_self_of_norm hg1]; noncomm_ring
      _ = _ := by noncomm_ring
  simp only [volPull, e]
  exact vol3_conj (mul_star_self_of_norm hg1) _ _ _

end QOU.TripleLinking
