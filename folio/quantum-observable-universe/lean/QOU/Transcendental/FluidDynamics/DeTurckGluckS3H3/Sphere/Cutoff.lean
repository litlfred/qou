import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# Cutoff functions at the identity of the 3-sphere

`χ n z = θ((n+1)(1 - re z) - 1)` with a smooth `θ` that is `0` on `(-∞, 0]` and `1` on `[1, ∞)`. The flux of the gradient of the fundamental
solution of the Laplacian through the shell where `χ n` varies tends to `1`; this follows from the volume `2π²` of `S³`, since the Laplacian
of that function is the constant `-1/(2π²)` off the pole.

Archimedean step: T2 an approximate unit from cutoff functions

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

/-- The argument of the cutoff. -/
noncomputable def arg (n : ℕ) (z : S3) : ℝ := ((n : ℝ) + 1) * (1 - re z) - 1

/-- The cutoff functions. -/
noncomputable def cut (n : ℕ) (z : S3) : ℝ := smoothTransition (arg n z)

/-- The density of their derivatives. -/
noncomputable def cutD (n : ℕ) (z : S3) : ℝ := -((n : ℝ) + 1) * deriv smoothTransition (arg n z)

/-- The flux of the gradient of the fundamental solution. -/
noncomputable def flux (z : S3) : ℝ := -(1 / (4 * π ^ 2)) * (kJ (re z) + re z)

lemma continuous_arg (n : ℕ) : Continuous (arg n) := by
  have := continuous_re
  unfold arg; fun_prop

lemma smooth_st : ContDiff ℝ 1 smoothTransition := smoothTransition.contDiff

lemma hasDerivAt_st (x : ℝ) : HasDerivAt smoothTransition (deriv smoothTransition x) x :=
  (smooth_st.differentiable le_rfl x).hasDerivAt

lemma deriv_st_neg {x : ℝ} (h : x < 0) : deriv smoothTransition x = 0 := by
  have : smoothTransition =ᶠ[𝓝 x] fun _ => 0 := (gt_mem_nhds h).mono fun y hy => smoothTransition.zero_of_nonpos (le_of_lt hy)
  rw [this.deriv_eq, deriv_const]

lemma deriv_st_one {x : ℝ} (h : 1 < x) : deriv smoothTransition x = 0 := by
  have : smoothTransition =ᶠ[𝓝 x] fun _ => 1 := (lt_mem_nhds h).mono fun y hy => smoothTransition.one_of_one_le (le_of_lt hy)
  rw [this.deriv_eq, deriv_const]

lemma deriv_st_nonneg (x : ℝ) : 0 ≤ deriv smoothTransition x := smoothTransition.monotone.deriv_nonneg

lemma continuous_cutD (n : ℕ) : Continuous (cutD n) :=
  continuous_const.mul ((smooth_st.continuous_deriv le_rfl).comp (continuous_arg n))

lemma hasFlow_cut_n (n : ℕ) : HasFlow flow (cut n) fun a z => cutD n z * -im z a where
  cont := smooth_st.continuous.comp (continuous_arg n)
  cont' a := (continuous_cutD n).mul ((EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp continuous_im).neg
  deriv a z := by
    have h := (((hasDerivAt_re a z).const_sub 1).const_mul ((n : ℝ) + 1)).sub_const 1
    have h2 : HasDerivAt smoothTransition (deriv smoothTransition (arg n z)) (((n : ℝ) + 1) * (1 - re (flow a 0 * z)) - 1) := by
      rw [flow_zero]; exact hasDerivAt_st _
    refine (HasDerivAt.comp (0 : ℝ) h2 h).congr_deriv ?_
    rw [cutD]; ring

lemma arg_one_nhds (n : ℕ) : ∀ᶠ z in 𝓝 (1 : S3), arg n z < 0 := by
  have : arg n 1 < 0 := by simp [arg, re, one_v]
  exact (continuous_arg n).continuousAt.eventually_lt continuousAt_const this

lemma cut_zero (n : ℕ) : ∀ᶠ z in 𝓝 (1 : S3), cut n z = 0 :=
  (arg_one_nhds n).mono fun _ h => smoothTransition.zero_of_nonpos h.le

lemma cutD_zero (n : ℕ) : ∀ᶠ z in 𝓝 (1 : S3), cutD n z = 0 :=
  (arg_one_nhds n).mono fun _ h => by rw [cutD, deriv_st_neg h, mul_zero]

lemma abs_cut_le (n : ℕ) (z : S3) : |cut n z| ≤ 1 := by
  rw [cut, abs_of_nonneg (smoothTransition.nonneg _)]; exact smoothTransition.le_one _

lemma arg_large {δ : ℝ} (hδ : 0 < δ) : ∀ᶠ n : ℕ in atTop, ∀ z, δ ≤ 1 - re z → 1 < arg n z := by
  obtain ⟨N, hN⟩ := exists_nat_gt (2 / δ)
  filter_upwards [eventually_ge_atTop N] with n hn z hz
  have h1 : 2 < (n + 1 : ℝ) * δ := by
    have : (2 / δ) < n + 1 := hN.trans_le (by exact_mod_cast hn.trans (Nat.le_succ n))
    rwa [div_lt_iff₀ hδ] at this
  have h2 : (n + 1 : ℝ) * δ ≤ (n + 1 : ℝ) * (1 - re z) := mul_le_mul_of_nonneg_left hz (by positivity)
  unfold arg; linarith

lemma cut_one {z : S3} (hz : z ≠ 1) : ∀ᶠ n in atTop, cut n z = 1 :=
  (arg_large (sub_pos.2 (re_lt hz))).mono fun _ h => smoothTransition.one_of_one_le (h z le_rfl).le

lemma cutD_shrink {U : Set S3} (hU : U ∈ 𝓝 (1 : S3)) : ∀ᶠ n in atTop, ∀ z ∉ U, cutD n z = 0 := by
  obtain ⟨V, hVU, hV, h1⟩ := mem_nhds_iff.1 hU
  rcases (Vᶜ).eq_empty_or_nonempty with he | hne
  · exact Eventually.of_forall fun n z hz => absurd (hVU (by rw [compl_empty_iff] at he; rw [he]; trivial)) hz
  · obtain ⟨m, hm, hmax⟩ := hV.isClosed_compl.isCompact.exists_isMaxOn hne continuous_re.continuousOn
    have hm1 : m ≠ 1 := fun e => hm (e ▸ h1)
    filter_upwards [arg_large (sub_pos.2 (re_lt hm1))] with n hn z hz
    have := hn z (sub_le_sub_left (hmax fun h => hz (hVU h)) 1)
    rw [cutD, deriv_st_one this, mul_zero]

lemma continuousOn_kJ : ContinuousOn (fun z => kJ (re z)) {1}ᶜ := continuousOn_comp_re (continuousOn_kInt 0)

lemma continuousOn_kP : ContinuousOn (fun z => kP (re z)) {1}ᶜ := continuousOn_comp_re (continuousOn_const.mul (continuousOn_kInt 1))

lemma continuousOn_kP' : ContinuousOn (fun z => kP' (re z)) {1}ᶜ := continuousOn_comp_re (continuousOn_const.mul (continuousOn_kInt 2))

lemma continuousOn_kQ : ContinuousOn (fun z => kQ (re z)) {1}ᶜ :=
  (continuous_re.continuousOn.mul continuousOn_kP).add continuousOn_kJ

lemma continuousOn_flux : ContinuousOn flux {1}ᶜ :=
  continuousOn_const.mul (continuousOn_kJ.add continuous_re.continuousOn)

lemma continuous_im_apply (a : Fin 3) : Continuous fun z => im z a := (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp continuous_im

lemma continuous_cutD_flux (n : ℕ) : Continuous fun z => cutD n z * flux z :=
  continuous_cut (continuous_cutD n) (cutD_zero n) continuousOn_flux

lemma integrable_of_continuous {E : Type*} [NormedAddCommGroup E] {f : S3 → E} (h : Continuous f) : Integrable f vol :=
  h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace f)

/-- The integral of the flux. -/
lemma integral_cutD_flux (n : ℕ) : ∫ z, cutD n z * flux z ∂vol = 1 / (2 * π ^ 2) * ∫ z, cut n z ∂vol := by
  let F : Fin 3 → S3 → ℝ := fun a z => kQ (re z) * im z a
  let F' : Fin 3 → S3 → ℝ := fun a z => (2 * kP (re z) + re z * kP' (re z)) * -im z a * im z a + kQ (re z) * im' a z a
  have cF : ∀ a, ContinuousOn (F a) {1}ᶜ := fun a => continuousOn_kQ.mul (continuous_im_apply a).continuousOn
  have cF' : ∀ a, ContinuousOn (F' a) {1}ᶜ := fun a => by
    have h1 := (continuous_im_apply a).continuousOn (s := {1}ᶜ)
    have h2 : Continuous fun z => im' a z a := by
      have := continuous_im_apply 0; have := continuous_im_apply 1; have := continuous_im_apply 2; have := continuous_re
      simp only [im', PiLp.add_apply, PiLp.smul_apply, cross_eq]
      fin_cases a <;> simp <;> fun_prop
    exact ((((continuousOn_const.mul continuousOn_kP).add (continuous_re.continuousOn.mul continuousOn_kP')).mul h1.neg).mul h1).add
      (continuousOn_kQ.mul h2.continuousOn)
  have dF : ∀ a z, z ≠ 1 → HasDerivAt (fun s => F a (flow a s * z)) (F' a z) 0 := fun a z hz => by
    refine ((hasDerivAt_comp_re a (hasDerivAt_kQ (re_lt hz))).mul (hasDerivAt_coord' (hasDerivAt_im a z) a)).congr_deriv ?_
    simp only [flow_zero, F']
  have h := fun a => hasFlow_cut flows a (hasFlow_cut_n n) (cut_zero n) (cutD_zero n) (cF a) (cF' a) (dF a)
  have h0 := fun a => integral_flow (μ := vol) ⟨fun _ => flows.add a, fun _ => flows.cont a⟩ (h a) (HasCompactSupport.of_compactSpace _) ()
  have h1 : ∑ a, ∫ z, (cut n z • F' a z + (cutD n z * -im z a) • F a z) ∂vol = 0 := Finset.sum_eq_zero fun a _ => h0 a
  rw [← integral_finset_sum _ fun a _ => integrable_of_continuous ((h a).cont' ())] at h1
  have e : ∀ z, ∑ a, (cut n z • F' a z + (cutD n z * -im z a) • F a z) = -2 * cut n z + 4 * π ^ 2 * (cutD n z * flux z) := fun z => by
    by_cases hz : z = 1
    · subst hz
      simp [(cut_zero n).self_of_nhds, (cutD_zero n).self_of_nhds]
    · have r1 := rel_p hz
      have r2 := rel_p' hz
      have r3 := re_im z
      have e1 : ∑ a, F' a z = -2 := by
        simp only [F', Fin.sum_univ_three, im', kQ, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply]
        generalize kP' (re z) = p' at *
        generalize kP (re z) = p at *
        generalize kJ (re z) = j at *
        generalize re z = c at *
        generalize im z = Z at *
        simp
        grind
      have e2 : ∑ a, im z a * F a z = kJ (re z) + re z := by
        rw [← Q_mul hz, norm_im_sq, ← r3, Fin.sum_univ_three]; simp only [F]; ring
      have e3 : 4 * π ^ 2 * flux z = -(kJ (re z) + re z) := by rw [flux]; field_simp
      have e4 : ∑ a, (cut n z • F' a z + (cutD n z * -im z a) • F a z) = cut n z * ∑ a, F' a z - cutD n z * ∑ a, im z a * F a z := by
        simp only [Fin.sum_univ_three, smul_eq_mul]; ring
      rw [e4, e1, e2]; linear_combination cutD n z * -e3
  simp only [e] at h1
  rw [integral_add ((integrable_of_continuous (hasFlow_cut_n n).cont).const_mul _)
    ((integrable_of_continuous (continuous_cutD_flux n)).const_mul _), integral_const_mul, integral_const_mul] at h1
  have hp := pi_ne_zero
  field_simp
  linarith

/-- **The cutoff functions.** -/
theorem isCut : Cut flow vol (fun a z => -im z a) flux cut cutD where
  flow := hasFlow_cut_n
  zero := cut_zero
  zero' := cutD_zero
  bound := abs_cut_le
  one _ := cut_one
  nonneg n z := by
    by_cases hz : z = 1
    · subst hz; rw [(cutD_zero n).self_of_nhds, zero_mul]
    · have h1 := one_le_J hz
      have h2 := neg_one_le_re z
      have h3 := deriv_st_nonneg (arg n z)
      have : cutD n z * flux z = ((n : ℝ) + 1) * deriv smoothTransition (arg n z) * (1 / (4 * π ^ 2) * (kJ (re z) + re z)) := by
        rw [cutD, flux]; ring
      rw [this]
      have : 0 ≤ kJ (re z) + re z := by linarith
      positivity
  int n := integrable_of_continuous (continuous_cutD_flux n)
  lim := by
    have h : Tendsto (fun n => ∫ z, cut n z ∂vol) atTop (𝓝 (∫ _z : S3, (1 : ℝ) ∂vol)) :=
      tendsto_integral_of_dominated_convergence (fun _ => 1) (fun n => (hasFlow_cut_n n).cont.aestronglyMeasurable)
        (integrable_const _) (fun n => Eventually.of_forall fun z => abs_cut_le n z)
        ((ae_ne 1).mono fun z hz => tendsto_const_nhds.congr' ((cut_one hz).mono fun n hn => hn.symm))
    have hv : ∫ _z : S3, (1 : ℝ) ∂vol = 2 * π ^ 2 := by
      rw [integral_const, smul_eq_mul, mul_one, Measure.real, vol_univ, ENNReal.toReal_ofReal (by positivity)]
    rw [hv] at h
    simp only [integral_cutD_flux]
    have := h.const_mul (1 / (2 * π ^ 2))
    rwa [one_div_mul_cancel (by positivity)] at this
  shrink _ hU := cutD_shrink hU
  crit a z h := by
    by_cases hz : z = 1
    · subst hz; fin_cases a <;> simp [im, one_v]
    · have h1 := one_le_J hz
      have h2 := neg_one_le_re z
      have h3 : kJ (re z) + re z = 0 := by
        rw [flux] at h
        exact (mul_eq_zero.1 h).resolve_left (by have := pi_pos; simp)
      have h4 := re_im z
      have h5 : re z = -1 := by linarith
      rw [h5] at h4
      rw [neg_eq_zero]
      fin_cases a <;> simp <;> nlinarith [sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]

end QOU.FluidDynamics.S3
