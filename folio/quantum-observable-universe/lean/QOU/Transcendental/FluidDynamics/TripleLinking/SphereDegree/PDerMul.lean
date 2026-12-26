import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer

/-!
# The degree of maps of the 3-torus into the 3-sphere: `pDer_mul`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `pDer_mul`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_mul {f g : E3 → ℍ[ℝ]} {x : E3} (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) (i : Fin 3) :
    pDer (fun y => f y * g y) i x = f x * pDer g i x + pDer f i x * g x := by
  have := (hf.hasFDerivAt.mul' hg.hasFDerivAt).fderiv
  show fderiv ℝ (fun y => f y * g y) x _ = _
  rw [show (fun y => f y * g y) = f * g from rfl, this]; rfl

end QOU.TripleLinking
