import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.NormSqCoord

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `uRoot_mul_self`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `uRoot_mul_self`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma uRoot_mul_self {q : ℍ[ℝ]} (h1 : ‖q‖ = 1) (h : 0 ≤ q.re) : uRoot q * uRoot q = q := by
  have e1 := normSq_coord q
  rw [h1] at e1
  have e2 : ‖1 + q‖ ^ 2 = 2 * (1 + q.re) := by
    rw [normSq_coord]; simp only [Quaternion.re_add, Quaternion.re_one, Quaternion.imI_add, Quaternion.imI_one, Quaternion.imJ_add,
      Quaternion.imJ_one, Quaternion.imK_add, Quaternion.imK_one]; linarith
  have e3 : (1 + q) * (1 + q) = (2 * (1 + q.re)) • q := by
    ext <;> simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_add, Quaternion.re_one,
      Quaternion.imI_add, Quaternion.imI_one, Quaternion.imJ_add, Quaternion.imJ_one, Quaternion.imK_add, Quaternion.imK_one,
      Quaternion.re_smul, Quaternion.imI_smul, Quaternion.imJ_smul, Quaternion.imK_smul, smul_eq_mul] <;> linarith
  rw [uRoot, nrmQ, smul_mul_smul_comm, e3, ← e2, smul_smul, ← sq, inv_pow, inv_mul_cancel₀, one_smul]
  exact pow_ne_zero _ (norm_ne_zero_iff.2 (one_add_ne h))

end QOU.TripleLinking
