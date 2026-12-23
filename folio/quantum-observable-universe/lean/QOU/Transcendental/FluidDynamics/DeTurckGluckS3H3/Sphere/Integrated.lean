import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere

For `V` of class `C¹`: the convolution with the kernel has no divergence (`sum_div`) and vanishes on gradients (`conv_grad`); its curl is
`V` minus a gradient (`sum_maxwell`, `conv_pot`); it is the integral with left translation (`sum_leftBS`). Each identity is the
divergence theorem for a field with a singularity at the identity.

Archimedean step: T3 integration by parts with a singular kernel

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma tendsto_re : Tendsto re (𝓝[≠] 1) (𝓝 1) := by
  have := continuous_re.tendsto (1 : S3)
  rw [re_eq_one.2 rfl] at this
  exact this.mono_left nhdsWithin_le_nhds

lemma im_one : im 1 = 0 := by ext i; fin_cases i <;> simp [im, one_v]

lemma tendsto_im : Tendsto im (𝓝[≠] 1) (𝓝 0) := by
  have := continuous_im.tendsto (1 : S3)
  rw [im_one] at this
  exact this.mono_left nhdsWithin_le_nhds

lemma ne_opp_nhds : ∀ᶠ z in 𝓝[≠] (1 : S3), z ≠ 1 ∧ z ≠ opp := by
  have h : (1 : S3) ≠ opp := fun e => by
    have := congrArg (fun z : S3 => re z) e
    simp [re, opp, one_v] at this
    norm_num at this
  exact eventually_mem_nhdsWithin.and (nhdsWithin_le_nhds (isOpen_compl_singleton.mem_nhds h))

lemma tendsto_J_im : Tendsto (fun z => kJ (re z) * ‖im z‖) (𝓝[≠] 1) (𝓝 π) := by
  have h : Tendsto (fun z : S3 => π - dist z 1) (𝓝[≠] 1) (𝓝 π) := by
    have : Continuous fun z : S3 => π - dist z 1 := by fun_prop
    have := this.tendsto 1
    rw [dist_self, sub_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  refine h.congr' (ne_opp_nhds.mono fun z hz => ?_)
  have a0 := dist_pos.2 hz.1
  have a1 := dist_lt_pi hz.2
  beta_reduce
  rw [re_eq_cos, norm_im, kJ_cos a0 a1, mul_assoc, inv_mul_cancel₀ (sin_pos_of_pos_of_lt_pi a0 a1).ne', mul_one]

lemma im_ne {z : S3} (h1 : z ≠ 1) (h : z ≠ opp) : ‖im z‖ ≠ 0 := by
  rw [norm_im]; exact (sin_pos_of_pos_of_lt_pi (dist_pos.2 h1) (dist_lt_pi h)).ne'

lemma tendsto_J_add : Tendsto (fun z => (kJ (re z) + re z) * ‖im z‖) (𝓝[≠] 1) (𝓝 π) := by
  have h := tendsto_J_im.add (tendsto_re.mul tendsto_im.norm)
  rw [norm_zero, mul_zero, add_zero] at h
  exact h.congr fun z => by ring

lemma tendsto_flux_inv : Tendsto (fun z => (flux z)⁻¹) (𝓝[≠] 1) (𝓝 0) := by
  have h := (tendsto_im.norm.div tendsto_J_add pi_ne_zero).const_mul (-(4 * π ^ 2))
  rw [norm_zero, zero_div, mul_zero] at h
  refine h.congr' (ne_opp_nhds.mono fun z hz => ?_)
  have := im_ne hz.1 hz.2
  have hp := pi_ne_zero
  simp only [flux, Pi.div_apply]; field_simp

lemma tendsto_flux_J : Tendsto (fun z => (flux z)⁻¹ * kJ (re z)) (𝓝[≠] 1) (𝓝 (-(4 * π ^ 2))) := by
  have h := (tendsto_J_im.div tendsto_J_add pi_ne_zero).const_mul (-(4 * π ^ 2))
  rw [div_self pi_ne_zero, mul_one] at h
  refine h.congr' (ne_opp_nhds.mono fun z hz => ?_)
  have := im_ne hz.1 hz.2
  have hp := pi_ne_zero
  simp only [flux, Pi.div_apply]; field_simp

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The divergence theorem on `S³` for a field with a singularity at `1`. -/
lemma integral_sum {F F' : Fin 3 → S3 → E} (hF : ∀ a, ContinuousOn (F a) {1}ᶜ) (hF' : ∀ a, ContinuousOn (F' a) {1}ᶜ)
    (hd : ∀ a z, z ≠ 1 → HasDerivAt (fun s => F a (flow a s * z)) (F' a z) 0) (hi : Integrable (fun z => ∑ a, F' a z) vol) {v₀ : E}
    (hv : Tendsto (fun z => (flux z)⁻¹ • ∑ a, -im z a • F a z) (𝓝[≠] 1) (𝓝 v₀)) : ∫ z, ∑ a, F' a z ∂vol = -v₀ :=
  integral_sum_flow flows isCut (vol_singleton 1) hF hF' hd (fun _ => HasCompactSupport.of_compactSpace _) hi hv

lemma integrable_apply {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {K : S3 → E →L[ℝ] F} (hK : Integrable K vol) {W : S3 → E} (hW : Continuous W) : Integrable (fun z => K z (W z)) vol := by
  obtain ⟨C, hC⟩ := (HasCompactSupport.of_compactSpace W).exists_bound_of_continuous hW
  refine (hK.norm.mul_const C).mono' (isBoundedBilinearMap_apply.continuous.comp_aestronglyMeasurable
    (hK.1.prodMk hW.aestronglyMeasurable)) (Eventually.of_forall fun z => ?_)
  exact ((K z).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hC z) (norm_nonneg _))

end general

lemma continuous_im' (a : Fin 3) : Continuous (im' a) :=
  (continuous_re.smul continuous_const).add (continuous_cross.comp (continuous_const.prodMk continuous_im))

lemma continuous_crossC {f g : S3 → T3} (hf : Continuous f) (hg : Continuous g) : Continuous fun z => cross (f z) (g z) :=
  continuous_cross.comp (hf.prodMk hg)

section fields

variable {U W : S3 → T3} (hU : Continuous U) (hW : Continuous W)

include hU

lemma continuousOn_ker (e : ℝ) : ContinuousOn (fun z => ker e z (U z)) {1}ᶜ := by
  have h1 := continuous_crossC continuous_im hU
  exact continuousOn_kP.smul ((continuous_re.smul h1).add ((continuous_crossC continuous_im h1).const_smul e)).continuousOn

include hW

lemma continuousOn_ker' (e : ℝ) (a : Fin 3) : ContinuousOn (fun z => ker' e a z (U z) (W z)) {1}ᶜ := by
  have h1 := continuous_crossC continuous_im hU
  have h2 := (continuous_im_apply a).neg
  have h3 := (continuous_crossC (continuous_im' a) hU).add (continuous_crossC continuous_im hW)
  exact ((continuousOn_kP'.mul h2.continuousOn).smul
    ((continuous_re.smul h1).add ((continuous_crossC continuous_im h1).const_smul e)).continuousOn).add
    (continuousOn_kP.smul (((h2.smul h1).add (continuous_re.smul h3)).add
      (((continuous_crossC (continuous_im' a) h1).add (continuous_crossC continuous_im h3)).const_smul e)).continuousOn)

end fields

/-- A linear map on `ℝ³` in terms of its values on the basis. -/
lemma D_eq_sum {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (V : S3 → E) (y : S3) (b : T3) :
    D V y b = b 0 • D V y (bas 0) + b 1 • D V y (bas 1) + b 2 • D V y (bas 2) := by
  rw [← D_smul, ← D_smul, ← D_smul, ← D_add, ← D_add]
  congr 1
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [bas_apply]

lemma div_eq (V : S3 → T3) (y : S3) : div V y = ∑ a, D V y (bas a) a := by
  simp only [div, cov, Fin.sum_univ_three, inner3, PiLp.add_apply, cross_apply3, bas_apply]; simp

lemma curl_eq (V : S3 → T3) (y : S3) : curl V y = ∑ a, cross (bas a) (D V y (bas a)) - (2 : ℝ) • V y := by
  refine PiLp.ext fun i => ?_
  simp only [curl, cov, Fin.sum_univ_three, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply]
  fin_cases i <;> simp <;> ring

lemma sum_rot_conj (z : S3) (d : Fin 3 → T3) :
    ∑ a, rot z ((rot z⁻¹ (bas a)) 0 • d 0 + (rot z⁻¹ (bas a)) 1 • d 1 + (rot z⁻¹ (bas a)) 2 • d 2) a = ∑ a, d a a := by
  have h3 := re_im z
  simp only [Fin.sum_univ_three, inner3, rot, re_inv, im_inv, PiLp.add_apply, PiLp.smul_apply, PiLp.neg_apply, smul_eq_mul, cross_apply3,
    bas_apply]
  generalize re z = c at *
  generalize im z = Z at *
  generalize d 0 = d0 at *
  generalize d 1 = d1 at *
  generalize d 2 = d2 at *
  simp
  grind

lemma sum_ker_conj (z : S3) (d : Fin 3 → ℝ) :
    ∑ a, ((rot z⁻¹ (bas a)) 0 • d 0 + (rot z⁻¹ (bas a)) 1 • d 1 + (rot z⁻¹ (bas a)) 2 • d 2) • ker (-1) z (bas a) =
      ker 1 z (∑ a, d a • bas a) := by
  have h3 := re_im z
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, inner3, rot, re_inv, im_inv, ker, PiLp.add_apply, PiLp.smul_apply, PiLp.neg_apply, smul_eq_mul,
    cross_apply3, bas_apply]
  generalize kP (re z) = p at *
  generalize re z = c at *
  generalize im z = Z at *
  fin_cases i <;> simp <;> grind

end QOU.FluidDynamics.S3
