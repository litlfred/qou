import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.ContinuousCuPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.CuOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.CuZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.FluxEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.HasDerivAtCu

/-!
# Cutoff functions at the identity of hyperbolic space: `integral_cu_flux`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `integral_cu_flux`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma integral_cu_flux (n : ℕ) (hn : 1 ≤ n) : ∫ x, cu' n (ch x) * flux x ∂vol = 1 := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hzero : ∀ c : ℝ, 3 < c → cu n c = 1 ∧ cu' n c = 0 := fun c hc => cu_one n (by
    refine lt_of_le_of_lt ((div_le_iff₀ (by positivity)).2 ?_) (show (1 : ℝ) < c - 1 by linarith); linarith)
  have h2 : 3 < cosh 2 := by
    have h := Real.quadratic_le_exp_of_nonneg (zero_le_one (α := ℝ))
    rw [cosh_eq]
    have e : exp 2 = exp 1 * exp 1 := by rw [← exp_add]; norm_num
    have := exp_pos (-2)
    nlinarith
  have hd : Measurable fun x : H3 => dist x 1 := (continuous_id.dist continuous_const).measurable
  have h1 : ∫ x, cu' n (ch x) * flux x ∂vol = ∫ x in Metric.ball 1 2, cu' n (cosh (dist x 1)) * (4 * π * sinh (dist x 1))⁻¹ ∂vol := by
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (s := Metric.ball (1 : H3) 2) fun x hx => ?_]
    · refine integral_congr_ae (ae_restrict_of_ae ((ae_ne 1).mono fun x hx => ?_))
      beta_reduce
      rw [flux_eq hx, ch, one_div]
    · rw [mem_ball_iff_ch two_pos, not_lt] at hx
      rw [(hzero _ (h2.trans_le hx)).2, zero_mul]
  let G : ℝ → ℝ := fun r => cu' n (cosh r) * (4 * π * sinh r)⁻¹
  have hG : Measurable G := ((continuous_cu' n).comp continuous_cosh).measurable.mul (by fun_prop)
  have h3 : ∫ x in Metric.ball 1 2, G (dist x 1) ∂vol = ∫ r in Ioo 0 2, cu' n (cosh r) * sinh r := by
    rw [← integral_map (φ := fun x : H3 => dist x 1) hd.aemeasurable hG.aestronglyMeasurable,
      DeTurckGluck.map_dist_restrict_ball (g := .hyperbolic) (μ := vol) (x := (1 : H3)) two_pos (fun r h0 _ => vol_ball 1 h0),
      integral_withDensity_eq_integral_toReal_smul (by unfold DeTurckGluck.sphereArea; fun_prop) (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
    refine setIntegral_congr_fun measurableSet_Ioo fun r hr => ?_
    have hs := (sinh_pos_iff.2 hr.1).ne'
    have := pi_ne_zero
    simp only [G, smul_eq_mul]
    rw [ENNReal.toReal_ofReal (by unfold DeTurckGluck.sphereArea; positivity), DeTurckGluck.sphereArea]
    field_simp
  rw [h1, h3, ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le two_pos.le,
    intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun r => cu n (cosh r)) (fun r _ => (hasDerivAt_cu n _).comp r (hasDerivAt_cosh r))
      ((((continuous_cu' n).comp continuous_cosh).mul continuous_sinh).intervalIntegrable _ _), (hzero _ h2).1,
    (cu_zero n (by rw [cosh_zero]; norm_num)).1, sub_zero]

end QOU.FluidDynamics.H3
