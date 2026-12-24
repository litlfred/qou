import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs

/-!
# The degree of a map that commutes with a map into the 2-sphere: `norm_circ`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `norm_circ`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma norm_circ {q : ℍ[ℝ]} (hq : IsIm q) (h1 : ‖q‖ = 1) {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) : ‖circ c s q‖ = 1 := by
  have n := normSq_coord q
  have hq' : q.re = 0 := hq
  rw [h1, hq'] at n
  have : ‖circ c s q‖ ^ 2 = 1 := by
    rw [normSq_coord]
    simp only [circ, Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_smul, Quaternion.imI_smul,
      Quaternion.imJ_smul, Quaternion.imK_smul, Quaternion.re_one, Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one, hq', smul_eq_mul]
    linear_combination h - s ^ 2 * n
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 this

end QOU.TripleLinking
