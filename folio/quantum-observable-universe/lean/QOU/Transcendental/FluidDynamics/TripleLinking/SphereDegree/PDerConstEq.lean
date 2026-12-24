import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer

/-!
# The degree of maps of the 3-torus into the 3-sphere: `pDer_const_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `pDer_const_eq`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_const_eq {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E3 → F} {c : F} (h : ∀ x, f x = c) (i : Fin 3) (x : E3) :
    pDer f i x = 0 := by
  have : f = fun _ => c := funext h
  simp [pDer, this]

end QOU.TripleLinking
