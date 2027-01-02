import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `perp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `perp`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

namespace SphMap
variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma perp (h : SphMap G p) (x : E3) : (G x).imI ^ 2 + (G x).imJ ^ 2 + (G x).imK ^ 2 = 1 ∧ ∀ i, IsIm (pDer G i x) ∧
    (G x).imI * (pDer G i x).imI + (G x).imJ * (pDer G i x).imJ + (G x).imK * (pDer G i x).imK = 0 := by
  have hr : (G x).re = 0 := h.im x
  refine ⟨?_, fun i => ?_⟩
  · have := normSq_coord (G x); rw [h.unit, hr] at this; linarith
  · let re : ℍ[ℝ] →L[ℝ] ℝ := ⟨⟨⟨fun q => q.re, fun _ _ => rfl⟩, fun _ _ => rfl⟩, Quaternion.continuous_re⟩
    have e := (re.hasFDerivAt.comp x (h.smooth.differentiable one_ne_zero x).hasFDerivAt).fderiv
    have z := pDer_const_eq (f := re ∘ G) (c := 0) (fun y => h.im y) i x
    have i1 : IsIm (pDer G i x) := by rw [pDer, e] at z; exact z
    have i2 := isIm_logL h.smooth h.unit i x
    refine ⟨i1, ?_⟩
    simp only [IsIm, logL, Quaternion.re_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star, hr] at i2
    linarith

end SphMap

end QOU.TripleLinking
