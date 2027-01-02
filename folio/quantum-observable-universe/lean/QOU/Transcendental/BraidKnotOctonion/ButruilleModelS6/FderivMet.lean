import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.HasFDerivAtCompNeg

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 34 of 36: `fderiv_met`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.fderiv_met`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

-- `3` is the value in Mathlib's own build.
set_option maxSynthPendingDepth 3 in
theorem fderiv_met : fderiv ℝ metE 0 = 0 := by
  have h1 := (contDiff_met.differentiable (by simp) 0).hasFDerivAt
  have h2 : (fun u => metE (-u)) = metE := by
    funext u
    have h3 : facE (-u) = facE u := by simp [facE, aff_dot_aff]
    refine ContinuousLinearMap.ext fun v => ContinuousLinearMap.ext fun w => ?_
    simp [met_apply, h3]
  have h6 : HasFDerivAt (fun u => metE (-u))
      ((fderiv ℝ metE 0).comp (-ContinuousLinearMap.id ℝ E6)) (0 : E6) :=
    hasFDerivAt_comp_neg h1
  rw [h2] at h6
  have h7 := h6.unique h1
  refine ContinuousLinearMap.ext fun a => ?_
  have h8 := DFunLike.congr_fun h7 a
  have h9 : -(fderiv ℝ metE 0 a) = fderiv ℝ metE 0 a :=
    (map_neg (fderiv ℝ metE 0) a).symm.trans h8
  have h10 : (2 : ℝ) • fderiv ℝ metE 0 a = 0 := by linear_combination (norm := module) -h9
  exact (smul_eq_zero_iff_right (two_ne_zero (α := ℝ))).mp h10

end QOU.Eightfold.ButruilleNK.S6
