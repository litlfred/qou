import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.AeNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `integrableOn_ball`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `integrableOn_ball`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma integrableOn_ball {E : Type*} [NormedAddCommGroup E] {f : H3 → E} (hf : AEStronglyMeasurable f vol) {R C : ℝ} (hR : 0 < R)
    (h : ∀ x ∈ Metric.ball (1 : H3) R, x ≠ 1 → ‖f x‖ * ‖hy x‖ ^ 2 ≤ C) : IntegrableOn f (Metric.ball 1 R) vol := by
  refine ⟨hf.restrict, ?_⟩
  have hd : Measurable fun x : H3 => dist x 1 := (continuous_id.dist continuous_const).measurable
  have hm : Measurable fun r : ℝ => ENNReal.ofReal (C / sinh r ^ 2) := by fun_prop
  calc ∫⁻ x in Metric.ball 1 R, ‖f x‖ₑ ∂vol ≤ ∫⁻ x in Metric.ball 1 R, ENNReal.ofReal (C / sinh (dist x 1) ^ 2) ∂vol := by
        refine lintegral_mono_ae ?_
        filter_upwards [ae_restrict_of_ae (ae_ne 1), ae_restrict_mem Metric.isOpen_ball.measurableSet] with x h1 h2
        have hs : 0 < sinh (dist x 1) := sinh_pos_iff.2 (dist_pos.2 h1)
        rw [← ofReal_norm]
        refine ENNReal.ofReal_le_ofReal ((le_div_iff₀ (by positivity)).2 ?_)
        rw [← norm_hy]; exact h x h2 h1
    _ = ∫⁻ r in Ioo 0 R, ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r) * ENNReal.ofReal (C / sinh r ^ 2) := by
        have e := lintegral_withDensity_eq_lintegral_mul (volume.restrict (Ioo 0 R))
          (f := fun r => ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r)) (by unfold DeTurckGluck.sphereArea; fun_prop) hm
        rw [← DeTurckGluck.map_dist_restrict_ball (g := .hyperbolic) (μ := vol) (x := (1 : H3)) hR
            (fun r h0 _ => vol_ball 1 h0), lintegral_map hm hd] at e
        exact e
    _ ≤ ∫⁻ r in Ioo 0 R, ENNReal.ofReal (4 * π * |C|) := by
        refine setLIntegral_mono measurable_const fun r hr => ?_
        have hs := sinh_pos_iff.2 hr.1
        rw [← ENNReal.ofReal_mul (by unfold DeTurckGluck.sphereArea; positivity)]
        refine ENNReal.ofReal_le_ofReal ?_
        rw [DeTurckGluck.sphereArea, mul_assoc, mul_div_cancel₀ _ (by positivity)]
        exact mul_le_mul_of_nonneg_left (le_abs_self C) (by positivity)
    _ < ⊤ := by
        rw [setLIntegral_const, Real.volume_Ioo]
        exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top ENNReal.ofReal_lt_top

end QOU.FluidDynamics.H3
