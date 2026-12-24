import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs

/-!
# The degree of maps of the 3-torus into the 3-sphere: `pDer`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `pDer`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsPer.pDer {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E3 → F} (h : IsPer f) (i : Fin 3) : IsPer (pDer f i) := by
  intro x j
  have e : (fun y => f (y + Pi.single j 1)) = f := funext fun y => h y j
  unfold TripleLinking.pDer
  rw [← fderiv_comp_add_right (𝕜 := ℝ) (f := f), e]

end QOU.TripleLinking
