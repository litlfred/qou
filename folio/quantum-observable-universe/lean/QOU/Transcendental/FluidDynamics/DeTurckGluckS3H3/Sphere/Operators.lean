import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions

Archimedean step: T3 the Biot–Savart integral as a convolution

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

/-- The cross product as a continuous bilinear map. -/
noncomputable def crossL : EuclideanSpace ℝ (Fin 3) →L[ℝ] EuclideanSpace ℝ (Fin 3) →L[ℝ] EuclideanSpace ℝ (Fin 3) :=
  LinearMap.toContinuousLinearMap (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ
    LinearMap.mk₂ ℝ cross (fun a b c => by simp only [cross_eq]; ext i; fin_cases i <;> simp <;> ring)
      (fun r a b => by simp only [cross_eq]; ext i; fin_cases i <;> simp <;> ring)
      (fun a b c => by simp only [cross_eq]; ext i; fin_cases i <;> simp <;> ring)
      (fun r a b => by simp only [cross_eq]; ext i; fin_cases i <;> simp <;> ring))

lemma crossL_apply (u v : EuclideanSpace ℝ (Fin 3)) : crossL u v = cross u v := rfl

namespace S3

/-- The kernel `ker` with values in the operators. -/
noncomputable def kerL (e : ℝ) (z : S3) : T3 →L[ℝ] T3 :=
  kP (re z) • (re z • crossL (im z) + e • (crossL (im z)).comp (crossL (im z)))

lemma kerL_apply (e : ℝ) (z : S3) (v : T3) : kerL e z v = ker e z v := rfl

/-- The kernel `v ↦ f(re z) ⟨im z, v⟩`. -/
noncomputable def dotL (f : ℝ → ℝ) (z : S3) : T3 →L[ℝ] ℝ := f (re z) • innerSL ℝ (im z)

lemma dotL_apply (f : ℝ → ℝ) (z : S3) (v : T3) : dotL f z v = f (re z) * inner ℝ (im z) v := rfl

lemma aesm_of_continuousOn {E : Type*} [NormedAddCommGroup E] [SecondCountableTopologyEither S3 E] {f : S3 → E}
    (h : ContinuousOn f {1}ᶜ) : AEStronglyMeasurable f vol := by
  have h1 := h.aestronglyMeasurable (μ := vol) (measurableSet_singleton (1 : S3)).compl
  have h2 : vol.restrict ({1}ᶜ : Set S3) = vol := Measure.restrict_eq_self_of_ae_mem ((ae_ne 1).mono fun _ h => h)
  rwa [h2] at h1

lemma integrable_kerL (e : ℝ) : Integrable (kerL e) vol := by
  have hi := continuous_im
  have hc := continuous_re
  have h2 : Continuous fun z => crossL (im z) := crossL.continuous.comp hi
  refine integrable_of_bound (C := (π + 1) * (‖crossL‖ + |e| * ‖crossL‖ ^ 2))
    (aesm_of_continuousOn (continuousOn_kP.smul ((hc.smul h2).add ((h2.clm_comp h2).const_smul e)).continuousOn)) fun z h1 h => ?_
  have hp := P_nonneg h1
  have hZ := norm_im_le z
  have h0 := norm_nonneg (im z)
  have hx : ‖crossL (im z)‖ ≤ ‖crossL‖ * ‖im z‖ := crossL.le_opNorm _
  have hr : |re z| ≤ 1 := abs_le.2 ⟨neg_one_le_re z, re_le z⟩
  have b1 : ‖re z • crossL (im z)‖ ≤ ‖crossL‖ * ‖im z‖ := by
    rw [norm_smul, Real.norm_eq_abs]
    exact (mul_le_of_le_one_left (norm_nonneg _) hr).trans hx
  have b2 : ‖e • (crossL (im z)).comp (crossL (im z))‖ ≤ |e| * ‖crossL‖ ^ 2 * ‖im z‖ := by
    rw [norm_smul, Real.norm_eq_abs, mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg e)
    calc _ ≤ ‖crossL (im z)‖ * ‖crossL (im z)‖ := ContinuousLinearMap.opNorm_comp_le _ _
      _ ≤ (‖crossL‖ * ‖im z‖) * (‖crossL‖ * 1) := by gcongr; exact hx.trans (by gcongr)
      _ = _ := by ring
  have b3 : ‖kerL e z‖ ≤ kP (re z) * ((‖crossL‖ + |e| * ‖crossL‖ ^ 2) * ‖im z‖) := by
    rw [kerL, norm_smul, Real.norm_of_nonneg hp]
    exact mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (by linarith)) hp
  calc ‖kerL e z‖ * ‖im z‖ ^ 2 ≤ kP (re z) * ((‖crossL‖ + |e| * ‖crossL‖ ^ 2) * ‖im z‖) * ‖im z‖ ^ 2 := by gcongr
    _ = (kP (re z) * ‖im z‖ * ‖im z‖ ^ 2) * (‖crossL‖ + |e| * ‖crossL‖ ^ 2) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (P_mul h1 h) (by positivity)

lemma integrable_dotL {f : ℝ → ℝ} (hf : ContinuousOn (fun z => f (re z)) {1}ᶜ) {C : ℝ}
    (h : ∀ z, z ≠ 1 → z ≠ opp → |f (re z)| * ‖im z‖ * ‖im z‖ ^ 2 ≤ C) : Integrable (dotL f) vol := by
  refine integrable_of_bound (C := C) (aesm_of_continuousOn (hf.smul ((innerSL ℝ).continuous.comp continuous_im).continuousOn))
    fun z h1 h2 => ?_
  rw [dotL, norm_smul, innerSL_apply_norm, Real.norm_eq_abs]
  exact h z h1 h2

lemma abs_Q_mul {z : S3} (h1 : z ≠ 1) (h : z ≠ opp) : |kQ (re z)| * ‖im z‖ * ‖im z‖ ^ 2 ≤ π + 1 := by
  have a := Q_mul h1
  have b := one_le_J h1
  have c := J_mul h1 h
  have d := norm_im_le z
  have e := re_le z
  have f := neg_one_le_re z
  have g := norm_nonneg (im z)
  have k : |kQ (re z)| * ‖im z‖ ^ 2 = kJ (re z) + re z := by
    rw [← abs_of_nonneg (sq_nonneg ‖im z‖), ← abs_mul, a, abs_of_nonneg (by linarith)]
  calc |kQ (re z)| * ‖im z‖ * ‖im z‖ ^ 2 = (|kQ (re z)| * ‖im z‖ ^ 2) * ‖im z‖ := by ring
    _ = kJ (re z) * ‖im z‖ + re z * ‖im z‖ := by rw [k]; ring
    _ ≤ π + 1 := by nlinarith

lemma integrable_Q : Integrable (dotL kQ) vol := integrable_dotL continuousOn_kQ fun _ => abs_Q_mul

lemma abs_J {z : S3} (h1 : z ≠ 1) : |kJ (re z)| = kJ (re z) := abs_of_nonneg (zero_le_one.trans (one_le_J h1))

lemma integrable_J : Integrable (dotL kJ) vol := integrable_dotL (C := π) continuousOn_kJ fun z h1 h => by
  rw [abs_J h1]
  have a := J_mul h1 h
  have b := norm_im_le z
  have c := norm_nonneg (im z)
  calc _ ≤ π * 1 := by gcongr; exact pow_le_one₀ c b
    _ = π := mul_one _

/-- **The Biot–Savart integral is a convolution.** -/
theorem BS_eq (V : S3 → T3) : BS V = fun y => (1 / (4 * π ^ 2)) • conv (kerL 1) V y := funext fun y => by
  change ∫ x in univ, cross (S3.transport y x (V x)) (deriv (DeTurckGluck.kernel .sphere) (dist x y) • gradDist x y) ∂vol = _
  rw [setIntegral_univ, ← integral_mul_left_eq_self _ y, conv, ← integral_smul]
  refine integral_congr_ae ?_
  filter_upwards [ae_ne 1, ae_ne opp] with z h1 h
  exact kernel_eq y h1 h _

lemma im_v (z : S3) : ‖im z‖ ^ 2 = 1 - re z ^ 2 := norm_im_sq z

/-- The first integral of `leftBS`. -/
lemma left_first (V : S3 → T3) (y : S3) :
    ∫ x, cross (V x) (deriv (fun α => -(1 / (4 * π ^ 2)) * (π - α) * cot α) (dist x y) • gradDist x y) ∂vol =
      (1 / (4 * π ^ 2)) • ∫ z, kQ (re z) • cross (im z) (V (y * z)) ∂vol := by
  rw [← integral_mul_left_eq_self _ y, ← integral_smul]
  refine integral_congr_ae ?_
  filter_upwards [ae_ne 1, ae_ne opp] with z h1 h
  have a0 := dist_pos.2 h1
  have a1 := dist_lt_pi h
  rw [dist_mul, smul_gradDist y h (q := 1 / (4 * π ^ 2) * kQ (re z)) (by rw [deriv_phi0 a0 a1, re_eq_cos]) h1]
  refine PiLp.ext fun i => ?_
  simp only [PiLp.neg_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

/-- The third integral of `leftBS`. -/
lemma left_third (V : S3 → T3) (y : S3) :
    ∫ x, inner ℝ (V x) (deriv (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) (dist x y) • gradDist x y) ∂vol =
      1 / (8 * π ^ 2) * conv (dotL kJ) V y := by
  rw [← integral_mul_left_eq_self _ y, conv, ← integral_const_mul]
  refine integral_congr_ae ?_
  filter_upwards [ae_ne 1, ae_ne opp] with z h1 h
  have a0 := dist_pos.2 h1
  have a1 := dist_lt_pi h
  rw [dist_mul, smul_gradDist y h (q := -(1 / (8 * π ^ 2) * kJ (re z))) (by rw [deriv_phi1 a0 a1, re_eq_cos]; ring) h1, dotL_apply,
    inner_neg_right, inner_smul_right, real_inner_comm]
  ring

/-- The potential. -/
lemma pot_eq (V : S3 → T3) (y : S3) : pot V y = -(1 / (4 * π ^ 2)) * ∫ z, (re z * kJ (re z)) * div V (y * z) ∂vol := by
  rw [pot, ← integral_mul_left_eq_self _ y, ← integral_const_mul]
  refine integral_congr_ae ?_
  filter_upwards [ae_ne 1, ae_ne opp] with z h1 h
  have a0 := dist_pos.2 h1
  have a1 := dist_lt_pi h
  rw [dist_mul, re_eq_cos, kJ_cos a0 a1, cot_eq_cos_div_sin]
  ring

end S3

end QOU.FluidDynamics
