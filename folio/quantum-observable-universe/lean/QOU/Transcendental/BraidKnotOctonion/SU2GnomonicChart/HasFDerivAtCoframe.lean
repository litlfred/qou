import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ContDiffOnMul

/-!
# The gnomonic chart of `S³ = SU(2)`, step 16 of 19: `hasFDerivAt_coframe`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.hasFDerivAt_coframe`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

/-- The left-invariant coframe of `S³` in the gnomonic chart. -/
noncomputable def coframe (u : V3) : V3 →L[ℝ] V3 :=
  (1 + dotL u u)⁻¹ • (ContinuousLinearMap.id ℝ V3 - crossL u)

theorem hasFDerivAt_coframe (u : V3) :
    HasFDerivAt (fun v => gnomonic ((gnomonic.symm u)⁻¹ * gnomonic.symm v)) (coframe u) u := by
  have h1 : (fun v => gnomonic ((gnomonic.symm u)⁻¹ * gnomonic.symm v)) =
      fun v => (1 + dotL u v)⁻¹ • ((ContinuousLinearMap.id ℝ V3 - crossL u) v - u) := by
    funext v
    rw [gnomonic_mul, (inv_eq _).1, (inv_eq _).2]
    change (re (glift u) - dotProduct (-im (glift u)) v)⁻¹ • (re (glift u) • v + -im (glift u) +
      crossProduct (-im (glift u)) v) = (1 + dotProduct u v)⁻¹ • (v - crossProduct u v - u)
    rw [re_glift, im_glift]
    have e1 : gfac u - dotProduct (-(gfac u • u)) v = gfac u * (1 + dotProduct u v) := by
      rw [neg_dotProduct, smul_dotProduct, smul_eq_mul]; ring
    have e2 : gfac u • v + -(gfac u • u) + crossProduct (-(gfac u • u)) v =
        gfac u • (v - crossProduct u v - u) := by
      rw [map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply]; module
    rw [e1, e2, smul_smul, mul_inv, mul_right_comm, inv_mul_cancel₀ (gfac_pos u).ne', one_mul]
  have h0 : (1 : ℝ) + dotL u u ≠ 0 := by have := dot_nonneg u; rw [dotL_apply]; linarith
  have hN : (ContinuousLinearMap.id ℝ V3 - crossL u) u - u = 0 := by
    change u - crossProduct u u - u = 0
    rw [cross_self]; simp
  rw [h1]
  have h2 := ((hasDerivAt_inv h0).comp_hasFDerivAt u
    (((dotL u).hasFDerivAt (x := u)).const_add 1)).smul
    (((ContinuousLinearMap.id ℝ V3 - crossL u).hasFDerivAt (x := u)).sub_const u)
  refine h2.congr_fderiv ?_
  rw [hN]
  ext1 v
  simp [coframe]

end QOU.Eightfold.ButruilleNK.SU2
