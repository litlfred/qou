import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.MetProj

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 16 of 36: `cpx_proj`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.cpx_proj`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem cpx_proj {y : V7 ℝ} (h : 0 < y 0) (hy : y ⬝ᵥ y = aff u ⬝ᵥ aff u) (v : V7 ℝ) :
    cpxE (proj y) (dproj y v) = facE u • dproj y (cross7 y v) := by
  have h1 := mul_inv_cancel₀ h.ne'
  have h2 : cross7 y ((y 0)⁻¹ • v - ((y 0)⁻¹ * (v 0 * (y 0)⁻¹)) • y) = (y 0)⁻¹ • cross7 y v := by
    rw [map_sub, map_smul, map_smul, cross7_self, smul_zero, sub_zero]
  rw [cpx_apply, fac_proj h hy, aff_proj h.ne', ins_dproj h.ne', dproj_smul (inv_ne_zero h.ne'),
    inv_inv, map_smul, LinearMap.smul_apply, h2, map_smul, map_smul, smul_smul, smul_smul,
    smul_smul]
  congr 1
  linear_combination (facE u * (1 + y 0 * (y 0)⁻¹)) * h1

end QOU.Eightfold.ButruilleNK.S6
