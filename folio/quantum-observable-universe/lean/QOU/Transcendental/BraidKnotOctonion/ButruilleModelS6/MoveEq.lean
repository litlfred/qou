import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.ContinuousProjOn

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 25 of 36: `move_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.move_eq`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

/-- The central projection of the open half sphere at `e₁`. -/
noncomputable def chart : OpenPartialHomeomorph Sphere E6 where
  toFun x := proj x.1
  invFun u := unit (aff u) (aff_pos u)
  source := {x | 0 < x.1 0}
  target := Set.univ
  map_source' _ _ := trivial
  map_target' u _ := by
    change 0 < ((√(aff u ⬝ᵥ aff u))⁻¹ • aff u) 0
    rw [Pi.smul_apply, aff_zero, smul_eq_mul, mul_one]
    exact fac_pos u
  left_inv' x hx := by
    have hx : 0 < x.1 0 := hx
    refine Subtype.ext ?_
    change facE (proj x.1) • aff (proj x.1) = x.1
    rw [facE, aff_proj hx.ne', smul_dotProduct, dotProduct_smul, x.2, smul_eq_mul, smul_eq_mul,
      mul_one, Real.sqrt_mul_self (inv_pos.mpr hx).le, inv_inv, smul_smul, mul_inv_cancel₀ hx.ne',
      one_smul]
  right_inv' u _ := (proj_smul (fac_pos u).ne' (aff u)).trans (proj_aff u)
  open_source := isOpen_lt continuous_const ((continuous_apply 0).comp continuous_subtype_val)
  open_target := isOpen_univ
  continuousOn_toFun := continuous_proj_on.comp continuous_subtype_val.continuousOn fun _ h => h
  continuousOn_invFun := by
    refine (Continuous.subtype_mk (contDiff_fac.continuous.smul ?_) _).continuousOn
    exact continuous_const.add (LinearMap.toContinuousLinearMap ins).continuous

theorem move_eq (g : G2) (u : E6) : chart (g • chart.symm u) = mv g u := by
  change proj (G2.lin g (facE u • aff u)) = _
  rw [map_smul, proj_smul (fac_pos u).ne', mv]

end QOU.Eightfold.ButruilleNK.S6
