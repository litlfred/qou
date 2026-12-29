import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.FderivMet

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 35 of 36: `fderiv_cpx`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.fderiv_cpx`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem fderiv_cpx : fderiv ℝ cpxE 0 = crossE := by
  have h1 := (contDiff_cpx.differentiable (by simp) 0).hasFDerivAt
  have h2 : (fun u => cpxE u - cpxE (-u)) = fun u => (2 * facE u) • crossE u := by
    funext u
    have h3 : facE (-u) = facE u := by simp [facE, aff_dot_aff]
    refine ContinuousLinearMap.ext fun v => ?_
    change facE u • (J₀ v + crossE u v - omE u v • u) -
        facE (-u) • (J₀ v + crossE (-u) v - omE (-u) v • -u) =
      (2 * facE u) • crossE u v
    have h4 : crossE (-u) v = -crossE u v := by rw [map_neg]; rfl
    have h5 : omE (-u) v = -omE u v := by rw [map_neg]; rfl
    rw [h3, h4, h5]
    module
  have h5 : HasFDerivAt (fun u => cpxE (-u))
      ((fderiv ℝ cpxE 0).comp (-ContinuousLinearMap.id ℝ E6)) (0 : E6) :=
    hasFDerivAt_comp_neg h1
  have h6 : HasFDerivAt (fun u => cpxE u - cpxE (-u))
      (fderiv ℝ cpxE 0 - (fderiv ℝ cpxE 0).comp (-ContinuousLinearMap.id ℝ E6)) (0 : E6) :=
    h1.sub h5
  rw [h2] at h6
  have h7 := ((contDiff_fac.differentiable (by simp) (0 : E6)).hasFDerivAt.const_mul 2).smul
    crossE.hasFDerivAt
  have h8 := h6.unique h7
  refine ContinuousLinearMap.ext fun a => ?_
  have h9 : fderiv ℝ cpxE 0 a - fderiv ℝ cpxE 0 (-a) =
      (2 * facE 0) • crossE a + (2 * fderiv ℝ facE 0 a) • crossE 0 := DFunLike.congr_fun h8 a
  rw [map_neg, fac_zero, map_zero] at h9
  refine smul_right_injective _ (two_ne_zero (α := ℝ)) ?_
  change (2 : ℝ) • _ = (2 : ℝ) • _
  linear_combination (norm := module) h9

end QOU.Eightfold.ButruilleNK.S6
