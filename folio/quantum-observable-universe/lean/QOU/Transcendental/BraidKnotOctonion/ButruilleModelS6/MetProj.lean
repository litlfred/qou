import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.FacProj

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 15 of 36: `met_proj`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.met_proj`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem met_proj {y : V7 ℝ} (h : 0 < y 0) (hy : y ⬝ᵥ y = aff u ⬝ᵥ aff u) (v w : V7 ℝ) :
    metE (proj y) (dproj y v) (dproj y w) =
      facE u * facE u * (v ⬝ᵥ w) - facE u * facE u * (facE u * facE u) * ((y ⬝ᵥ v) * (y ⬝ᵥ w)) := by
  have h1 := inv_mul_cancel₀ h.ne'
  have h2 := fac_sq u
  have h3 (z : V7 ℝ) : dotE (proj y) (dproj y z) = aff (proj y) ⬝ᵥ ins (dproj y z) :=
    (aff_dot _ _).symm
  rw [met_apply, fac_proj h hy, h3, h3, dt_apply, aff_proj h.ne', ins_dproj h.ne',
    ins_dproj h.ne']
  simp only [smul_dotProduct, dotProduct_smul, sub_dotProduct, dotProduct_sub, smul_eq_mul, hy]
  rw [dotProduct_comm v y]
  linear_combination met_aux h1 h2 (y ⬝ᵥ v) (y ⬝ᵥ w) (v ⬝ᵥ w) ((y 0)⁻¹ * (v 0 * (y 0)⁻¹))
    ((y 0)⁻¹ * (w 0 * (y 0)⁻¹))

end QOU.Eightfold.ButruilleNK.S6
