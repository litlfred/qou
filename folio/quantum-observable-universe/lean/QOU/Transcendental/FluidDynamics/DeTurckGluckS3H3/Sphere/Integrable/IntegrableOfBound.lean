import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.AeNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.DistLtPi
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.NormIm

/-!
# Integrability of the kernels on the 3-sphere: `integrable_of_bound`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `integrable_of_bound`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

/-- **Integrability.** -/
theorem integrable_of_bound {E : Type*} [NormedAddCommGroup E] {f : S3 → E} (hf : AEStronglyMeasurable f vol) {C : ℝ}
    (h : ∀ z, z ≠ 1 → z ≠ opp → ‖f z‖ * ‖im z‖ ^ 2 ≤ C) : Integrable f vol := by
  refine ⟨hf, ?_⟩
  have hball : vol = vol.restrict (Metric.ball 1 π) := by
    refine (Measure.restrict_eq_self_of_ae_mem ((ae_ne opp).mono fun z hz => ?_)).symm
    exact dist_lt_pi hz
  have hd : Measurable fun z : S3 => dist z 1 := (continuous_id.dist continuous_const).measurable
  have hm : Measurable fun r : ℝ => ENNReal.ofReal (C / sin r ^ 2) := by fun_prop
  calc ∫⁻ z, ‖f z‖ₑ ∂vol ≤ ∫⁻ z, ENNReal.ofReal (C / sin (dist z 1) ^ 2) ∂vol := by
        refine lintegral_mono_ae ?_
        filter_upwards [ae_ne 1, ae_ne opp] with z h1 h2
        have hs : 0 < sin (dist z 1) := sin_pos_of_pos_of_lt_pi (dist_pos.2 h1) (dist_lt_pi h2)
        rw [← ofReal_norm]
        refine ENNReal.ofReal_le_ofReal ((le_div_iff₀ (by positivity)).2 ?_)
        rw [← norm_im]; exact h z h1 h2
    _ = ∫⁻ r in Ioo 0 π, ENNReal.ofReal (DeTurckGluck.sphereArea .sphere r) * ENNReal.ofReal (C / sin r ^ 2) := by
        have e := lintegral_withDensity_eq_lintegral_mul (volume.restrict (Ioo 0 π))
          (f := fun r => ENNReal.ofReal (DeTurckGluck.sphereArea .sphere r)) (by unfold DeTurckGluck.sphereArea; fun_prop) hm
        rw [← DeTurckGluck.map_dist_restrict_ball (g := .sphere) (μ := vol) (x := (1 : S3)) pi_pos
            (fun r h0 h1 => vol_ball 1 h0 h1), lintegral_map hm hd, ← hball] at e
        exact e
    _ ≤ ∫⁻ r in Ioo 0 π, ENNReal.ofReal (4 * π * |C|) := by
        refine setLIntegral_mono measurable_const fun r hr => ?_
        have hs := sin_pos_of_mem_Ioo hr
        rw [← ENNReal.ofReal_mul (by unfold DeTurckGluck.sphereArea; positivity)]
        refine ENNReal.ofReal_le_ofReal ?_
        rw [DeTurckGluck.sphereArea, mul_assoc, mul_div_cancel₀ _ (by positivity)]
        exact mul_le_mul_of_nonneg_left (le_abs_self C) (by positivity)
    _ < ⊤ := by
        rw [setLIntegral_const, Real.volume_Ioo]
        exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top ENNReal.ofReal_lt_top

end QOU.FluidDynamics.S3
