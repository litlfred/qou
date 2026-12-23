import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.DistanceDistribution

/-!
# Integrability of the kernels on the 3-sphere

A function on `S³` that is at most a multiple of `1/‖im z‖²` is integrable. The kernels satisfy such bounds.

Archimedean step: T3 integrability of a singularity of order two in dimension three

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma re_eq_cos (z : S3) : re z = cos (dist z 1) := by
  rw [cos_dist, inner_eq_re z] where
  inner_eq_re (z : S3) : inner ℝ z.v (1 : S3).v = re z := by
    rw [one_v, PiLp.inner_apply, Fin.sum_univ_four]; simp [re]

lemma norm_im (z : S3) : ‖im z‖ = sin (dist z 1) := by
  refine (pow_left_inj₀ (norm_nonneg _) (sin_nonneg_of_nonneg_of_le_pi dist_nonneg (dist_le_pi z 1)) two_ne_zero).1 ?_
  rw [norm_im_sq, re_eq_cos, ← sin_sq]

instance : IsFiniteMeasure vol := ⟨by rw [vol_univ]; exact ENNReal.ofReal_lt_top⟩

lemma vol_singleton (z : S3) : vol {z} = 0 := DeTurckGluck.sphereSpace.vol_singleton z

lemma ae_ne (z : S3) : ∀ᵐ x ∂vol, x ≠ z := by simpa [ae_iff] using vol_singleton z

/-- The point opposite to `1`. -/
noncomputable def opp : S3 := ⟨-(1 : S3).v, by rw [norm_neg, (1 : S3).norm_v]⟩

lemma dist_lt_pi {z : S3} (h : z ≠ opp) : dist z 1 < π := lt_of_le_of_ne (dist_le_pi z 1) fun e => h (S3.ext (by
  have h1 := cos_dist 1 z
  rw [dist_comm, e, cos_pi] at h1
  exact (inner_eq_neg_one_iff 1 z).1 h1.symm))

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

lemma den_le_one {c ρ : ℝ} (hc : -1 ≤ c) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) : den c ρ ≤ 1 := by
  have := mul_nonneg h0 (sub_nonneg.2 h1)
  unfold den; nlinarith

lemma one_le_kJ {c : ℝ} (h0 : -1 ≤ c) (h1 : c < 1) : 1 ≤ kJ c := by
  have hi : IntervalIntegrable (fun ρ => (ρ * (1 - ρ)) ^ 0 / den c ρ ^ (0 + 1)) volume 0 1 := by
    refine ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by unfold den; fun_prop) fun ρ hρ => ?_)
    rw [uIcc_of_le zero_le_one] at hρ
    exact pow_ne_zero _ (den_pos h1 hρ.1 hρ.2).ne'
  have := intervalIntegral.integral_mono_on zero_le_one (intervalIntegrable_const (c := (1 : ℝ))) hi fun ρ hρ => by
    rw [pow_zero, zero_add, pow_one]
    exact (one_le_div (den_pos h1 hρ.1 hρ.2)).2 (den_le_one h0 hρ.1 hρ.2)
  simpa [kJ, kInt] using this

variable {z : S3} (hz : z ≠ 1)

include hz

lemma one_le_J : 1 ≤ kJ (re z) := one_le_kJ (neg_one_le_re z) (re_lt hz)

lemma P_nonneg : 0 ≤ kP (re z) := by
  unfold kP kInt
  refine mul_nonneg two_pos.le (intervalIntegral.integral_nonneg zero_le_one fun ρ hρ => ?_)
  have := den_pos (re_lt hz) hρ.1 hρ.2
  have := mul_nonneg hρ.1 (sub_nonneg.2 hρ.2)
  positivity

/-- `J ‖Z‖ ≤ π`. -/
lemma J_mul (hz' : z ≠ opp) : kJ (re z) * ‖im z‖ ≤ π := by
  have h0 := dist_pos.2 hz
  have h1 := dist_lt_pi hz'
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  rw [re_eq_cos, norm_im, kJ_cos h0 h1, mul_assoc, inv_mul_cancel₀ hs, mul_one]
  linarith

omit hz in
lemma norm_im_le (z : S3) : ‖im z‖ ≤ 1 := by
  have := norm_im_sq z
  nlinarith [norm_nonneg (im z), sq_nonneg (re z)]

/-- `P ‖Z‖³ ≤ π + 1`. -/
lemma P_mul (hz' : z ≠ opp) : kP (re z) * ‖im z‖ * ‖im z‖ ^ 2 ≤ π + 1 := by
  have h1 := rel_p hz
  have h2 := J_mul hz hz'
  have h3 := norm_im_le z
  have h4 := norm_nonneg (im z)
  have h5 := one_le_J hz
  have h6 := re_le z
  rw [mul_right_comm, norm_im_sq, h1, add_mul, mul_assoc, one_mul]
  have : re z * (kJ (re z) * ‖im z‖) ≤ 1 * (kJ (re z) * ‖im z‖) := mul_le_mul_of_nonneg_right h6 (by positivity)
  linarith

/-- `Q ‖Z‖² = J + c`. -/
lemma Q_mul : kQ (re z) * ‖im z‖ ^ 2 = kJ (re z) + re z := by
  have h1 := rel_p hz
  rw [norm_im_sq, kQ]; linear_combination re z * h1

end QOU.FluidDynamics.S3
