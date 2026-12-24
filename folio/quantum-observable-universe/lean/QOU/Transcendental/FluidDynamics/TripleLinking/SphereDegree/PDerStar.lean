import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer

/-!
# The degree of maps of the 3-torus into the 3-sphere: `pDer_star`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `pDer_star`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_star {f : E3 → ℍ[ℝ]} {x : E3} (hf : DifferentiableAt ℝ f x) (i : Fin 3) :
    pDer (fun y => star (f y)) i x = star (pDer f i x) := by
  have := (conjL.hasFDerivAt.comp x hf.hasFDerivAt).fderiv
  show fderiv ℝ (conjL ∘ f) x _ = _
  rw [this]; rfl

end QOU.TripleLinking
