import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `pDer_clm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `pDer_clm`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma pDer_clm {F F' : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup F'] [NormedSpace ℝ F'] (A : F →L[ℝ] F') {f : E3 → F}
    {x : E3} (hf : DifferentiableAt ℝ f x) (i : Fin 3) : pDer (fun y => A (f y)) i x = A (pDer f i x) := by
  have := (A.hasFDerivAt.comp x hf.hasFDerivAt).fderiv
  show fderiv ℝ (A ∘ f) x _ = _
  rw [this]; rfl

end QOU.TripleLinking
