import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ContinuousGfac

/-!
# The gnomonic chart of `S³ = SU(2)`, step 11 of 19: `gnomonic_mul`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.gnomonic_mul`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

/-- The gnomonic chart `q ↦ Im q / Re q` on the open half `Re q > 0` of `S³`. -/
noncomputable def gnomonic : OpenPartialHomeomorph (SU 2) V3 where
  toFun p := (re p)⁻¹ • im p
  invFun := glift
  source := {p | 0 < re p}
  target := Set.univ
  map_source' _ _ := Set.mem_univ _
  map_target' u _ := by rw [Set.mem_setOf_eq, re_glift]; exact gfac_pos u
  left_inv' p hp := by
    have hp : 0 < re p := hp
    have h1 : 1 + dotProduct ((re p)⁻¹ • im p) ((re p)⁻¹ • im p) = ((re p)⁻¹) ^ 2 := by
      rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
      have h2 : re p * (re p)⁻¹ = 1 := mul_inv_cancel₀ hp.ne'
      linear_combination ((re p)⁻¹) ^ 2 * norm p - (re p * (re p)⁻¹ + 1) * h2
    have h3 : gfac ((re p)⁻¹ • im p) = re p := by
      rw [gfac, h1, Real.sqrt_sq (inv_pos.mpr hp).le, inv_inv]
    refine ext ?_ ?_
    · rw [re_glift, h3]
    · rw [im_glift, h3, smul_smul, mul_inv_cancel₀ hp.ne', one_smul]
  right_inv' u _ := by
    change (re (glift u))⁻¹ • im (glift u) = u
    rw [re_glift, im_glift, smul_smul, inv_mul_cancel₀ (gfac_pos u).ne', one_smul]
  open_source := isOpen_lt continuous_const continuous_re
  open_target := isOpen_univ
  continuousOn_toFun := (continuous_re.continuousOn.inv₀ fun _ hp => ne_of_gt hp).smul
    continuous_im.continuousOn
  continuousOn_invFun := (continuous_mk continuous_gfac
    (continuous_gfac.smul continuous_id) _).continuousOn

/-- Left multiplication by `p` in the gnomonic chart. -/
theorem gnomonic_mul (p : SU 2) (u : V3) : gnomonic (p * gnomonic.symm u) =
    (re p - dotProduct (im p) u)⁻¹ • (re p • u + im p + crossProduct (im p) u) := by
  change (re (p * glift u))⁻¹ • im (p * glift u) = _
  have h : re (p * glift u) = gfac u * (re p - dotProduct (im p) u) := by
    rw [re_mul, re_glift, im_glift, dotProduct_smul, smul_eq_mul]; ring
  have h' : im (p * glift u) = gfac u • (re p • u + im p + crossProduct (im p) u) := by
    rw [im_mul, re_glift, im_glift, map_smul, smul_add, smul_add, smul_comm (re p)]
  rw [h, h', smul_smul, mul_inv, mul_right_comm, inv_mul_cancel₀ (gfac_pos u).ne', one_mul]

end QOU.Eightfold.ButruilleNK.SU2
