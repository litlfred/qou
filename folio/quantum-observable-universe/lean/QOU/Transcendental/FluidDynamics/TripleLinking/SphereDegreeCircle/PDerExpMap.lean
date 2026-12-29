import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.HasFDerivAtLinAng

/-!
# The degree of a map that commutes with a map into the 2-sphere: `pDer_expMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `pDer_expMap`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma pDer_expMap (h : SphMap G p) (a : Fin 3 → ℤ) (j : Fin 3) (x : E3) : pDer (expMap a G) j x =
    (2 * π * a j) • circ (-sin (linAng a x)) (cos (linAng a x)) (G x) + sin (linAng a x) • pDer G j x := by
  have hL := hasFDerivAt_linAng a x
  have h1 := (hL.cos.smul_const (1 : ℍ[ℝ])).add (hL.sin.smul (h.smooth.differentiable one_ne_zero x).hasFDerivAt)
  have e : ∑ i, (a i : ℝ) * (Pi.single j 1 : E3) i = a j := by simp [Pi.single_apply]
  have h2 : fderiv ℝ (expMap a G) x = _ := h1.fderiv
  rw [pDer, h2]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.smul_apply, ContinuousLinearMap.sum_apply,
    ContinuousLinearMap.proj_apply, smul_eq_mul, e, circ, pDer, smul_add, smul_smul]
  rw [show -sin (linAng a x) * (2 * π) * a j = 2 * π * a j * -sin (linAng a x) by ring,
    show cos (linAng a x) * (2 * π) * a j = 2 * π * a j * cos (linAng a x) by ring]
  abel

end QOU.TripleLinking
