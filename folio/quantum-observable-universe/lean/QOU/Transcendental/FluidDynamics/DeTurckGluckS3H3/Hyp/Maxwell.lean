import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate

/-!
# Properties of the Biot–Savart integral in hyperbolic space

For `V` of class `C¹` with compact support: `div BS(V) = 0`, `curl BS(V) = V - ∇ pot(V)` and `BS(∇f) = 0`. Each identity is the
divergence theorem for a field with a singularity at the identity.

Archimedean step: T3 the equations of magnetostatics on `H³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma ch_one : ch 1 = 1 := by rw [ch_eq_cosh, dist_self, cosh_zero]

lemma hy_one : hy 1 = 0 := by ext i; fin_cases i <;> simp [hy, one_z, one_t]

lemma gch_one : gch 1 = 0 := by ext i; fin_cases i <;> simp [gch, hy_one, ch_one, one_t]

lemma dhy_one (v : T3) : dhy 1 v = v := by ext i; fin_cases i <;> simp [dhy, hy_one, one_t]

lemma tendsto_of_continuous {E : Type*} [TopologicalSpace E] {f : H3 → E} (h : Continuous f) : Tendsto f (𝓝[≠] 1) (𝓝 (f 1)) :=
  (h.tendsto 1).mono_left nhdsWithin_le_nhds

lemma tendsto_flux_inv : Tendsto (fun x => (flux x)⁻¹) (𝓝[≠] 1) (𝓝 0) := by
  have h := ((tendsto_of_continuous continuous_hy).norm).const_mul (4 * π)
  rw [hy_one, norm_zero, mul_zero] at h
  refine h.congr' (eventually_mem_nhdsWithin.mono fun x hx => ?_)
  beta_reduce
  rw [flux_eq hx, norm_hy, one_div, inv_inv]

lemma flux_kq {x : H3} (hx : x ≠ 1) : (flux x)⁻¹ * (kq (ch x) * (ch x ^ 2 - 1)) = 4 * π := by
  have h1 := (kq_pos hx).ne'
  have h2 := one_lt_ch hx
  have h3 : ch x ^ 2 - 1 ≠ 0 := by nlinarith
  have := pi_ne_zero
  rw [flux]; field_simp

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The divergence theorem on `H³` for a field with a singularity at `1`. -/
lemma integral_sum {F F' : Fin 3 → H3 → E} (hF : ∀ a, ContinuousOn (F a) {1}ᶜ) (hF' : ∀ a, ContinuousOn (F' a) {1}ᶜ)
    (hd : ∀ a x, x ≠ 1 → HasDerivAt (fun s => F a (flow a s * x)) (F' a x) 0) (hs : ∀ a, HasCompactSupport (F a))
    (hi : Integrable (fun x => ∑ a, F' a x) vol) {v₀ : E}
    (hv : Tendsto (fun x => (flux x)⁻¹ • ∑ a, hy x a • F a x) (𝓝[≠] 1) (𝓝 v₀)) : ∫ x, ∑ a, F' a x ∂vol = -v₀ :=
  integral_sum_flow flows isCut (vol_singleton 1) hF hF' hd hs hi hv

lemma integrable_apply {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {K : H3 → E →L[ℝ] F} (hK : LocallyIntegrable K vol) {W : H3 → E} (hW : Continuous W) (hs : HasCompactSupport W) :
    Integrable (fun x => K x (W x)) vol := by
  obtain ⟨C, hC⟩ := hs.exists_bound_of_continuous hW
  have h1 : IntegrableOn (fun x => K x (W x)) (tsupport W) vol :=
    ((hK.integrableOn_isCompact hs).norm.mul_const C).mono' (isBoundedBilinearMap_apply.continuous.comp_aestronglyMeasurable
      (hK.aestronglyMeasurable.restrict.prodMk hW.aestronglyMeasurable)) (Eventually.of_forall fun z =>
        ((K z).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hC z) (norm_nonneg _)))
  exact (integrableOn_iff_integrable_of_support_subset fun x hx => subset_tsupport W fun h => hx (by simp [h])).1 h1

end general

lemma continuous_crossC {f g : H3 → T3} (hf : Continuous f) (hg : Continuous g) : Continuous fun z => cross (f z) (g z) :=
  continuous_cross.comp (hf.prodMk hg)

lemma continuous_coord {U : H3 → T3} (hU : Continuous U) (i : Fin 3) : Continuous fun x => U x i :=
  (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.comp hU

section fields

variable {U W : H3 → T3} (hU : Continuous U) (hW : Continuous W)

include hU

lemma continuousOn_ker : ContinuousOn (fun x => ker x (U x)) {1}ᶜ :=
  continuousOn_kp.smul (continuous_crossC continuous_hy (continuous_dhy hU)).continuousOn

lemma continuous_rot : Continuous fun x => rot x (U x) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h4 := continuous_t
  have u0 := continuous_coord hU 0; have u1 := continuous_coord hU 1; have u2 := continuous_coord hU 2
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

include hW

lemma continuous_dhy' (a : Fin 3) : Continuous fun x => dhy' a x (U x) (W x) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h3 := continuous_hy_apply 2; have h4 := continuous_t
  have u0 := continuous_coord hU 0; have u1 := continuous_coord hU 1; have u2 := continuous_coord hU 2
  have w0 := continuous_coord hW 0; have w1 := continuous_coord hW 1; have w2 := continuous_coord hW 2
  have k0 := continuous_coord (continuous_hy' a) 0; have k1 := continuous_coord (continuous_hy' a) 1
  have k2 := continuous_coord (continuous_hy' a) 2
  have t' : Continuous fun x : H3 => if a = 2 then x.t else 0 := by split_ifs <;> fun_prop
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> (try split_ifs) <;> fun_prop)

lemma continuous_rot' (a : Fin 3) : Continuous fun x => rot' a x (U x) (W x) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h4 := continuous_t
  have u0 := continuous_coord hU 0; have u1 := continuous_coord hU 1; have u2 := continuous_coord hU 2
  have w0 := continuous_coord hW 0; have w1 := continuous_coord hW 1; have w2 := continuous_coord hW 2
  have k0 := continuous_coord (continuous_hy' a) 0; have k1 := continuous_coord (continuous_hy' a) 1
  have t' : Continuous fun x : H3 => if a = 2 then x.t else 0 := by split_ifs <;> fun_prop
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> (try split_ifs) <;> fun_prop)

lemma continuousOn_ker' (a : Fin 3) : ContinuousOn (fun x => ker' a x (U x) (W x)) {1}ᶜ :=
  ((continuousOn_kp'.mul (continuous_hy_apply a).continuousOn).smul
    (continuous_crossC continuous_hy (continuous_dhy hU)).continuousOn).add
    (continuousOn_kp.smul ((continuous_crossC (continuous_hy' a) (continuous_dhy hU)).add
      (continuous_crossC continuous_hy (continuous_dhy' hU hW a))).continuousOn)

end fields

lemma continuous_gch' (a : Fin 3) : Continuous (gch' a) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h4 := continuous_t; have h3 := continuous_hy_apply a
  have k0 := continuous_coord (continuous_hy' a) 0; have k1 := continuous_coord (continuous_hy' a) 1
  have t' : Continuous fun x : H3 => if a = 2 then x.t else 0 := by split_ifs <;> fun_prop
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> (try split_ifs) <;> fun_prop)

lemma continuous_row' (a b : Fin 3) : Continuous (row' a b) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h4 := continuous_t
  have k0 := continuous_coord (continuous_hy' b) 0; have k1 := continuous_coord (continuous_hy' b) 1
  have t' : Continuous fun x : H3 => if b = 2 then x.t else 0 := by split_ifs <;> fun_prop
  have h : row' a b = fun x => !₂[row' a b x 0, row' a b x 1, row' a b x 2] := funext fun x => by ext i; fin_cases i <;> rfl
  rw [h]
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases a <;> fin_cases i <;> simp [row'] <;> (try split_ifs) <;> fun_prop

lemma D_eq_sum {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (V : H3 → E) (y : H3) (b : T3) :
    D V y b = b 0 • D V y (bas 0) + b 1 • D V y (bas 1) + b 2 • D V y (bas 2) := by
  rw [← D_smul, ← D_smul, ← D_smul, ← D_add, ← D_add]
  congr 1
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [bas_apply]

lemma div_eq (V : H3 → T3) (y : H3) : div V y = ∑ a, D V y (bas a) a - 2 * V y 2 := by
  simp only [div, cov, covDeriv, Fin.sum_univ_three, inner3, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, bas_apply, e]
  simp; ring

lemma curl_eq (V : H3 → T3) (y : H3) : curl V y = ∑ a, cross (bas a) (D V y (bas a)) + cross (V y) e := by
  refine PiLp.ext fun i => ?_
  simp only [curl, cov, covDeriv, Fin.sum_univ_three, inner3, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3,
    bas_apply, e]
  fin_cases i <;> simp <;> ring

lemma sum_rot_conj (x : H3) (d : Fin 3 → T3) :
    ∑ a, rot x ((fr a x) 0 • d 0 + (fr a x) 1 • d 1 + (fr a x) 2 • d 2) a = ∑ a, d a a := by
  have h2 := t_mul x
  simp only [Fin.sum_univ_three, rot, fr, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  simp
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  grind

lemma sum_ker_conj (x : H3) (d : Fin 3 → ℝ) :
    ∑ a, ((fr a x) 0 • d 0 + (fr a x) 1 • d 1 + (fr a x) 2 • d 2) • ker x (row a x) = ker x (∑ a, d a • bas a) := by
  have h2 := t_mul x
  have lin : ∀ (r₀ r₁ r₂ : ℝ) (u₀ u₁ u₂ : T3), r₀ • ker x u₀ + r₁ • ker x u₁ + r₂ • ker x u₂ = ker x (r₀ • u₀ + r₁ • u₁ + r₂ • u₂) :=
    fun r₀ r₁ r₂ u₀ u₁ u₂ => by simp only [← kerL_apply, map_add, map_smul]
  rw [Fin.sum_univ_three, lin]
  congr 1
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, fr, row, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, bas_apply]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  fin_cases i <;> simp <;> grind

variable {V : H3 → T3}

/-- `x ↦ V(y x)`. -/
noncomputable abbrev tr (V : H3 → T3) (y : H3) (x : H3) : T3 := V (y * x)

/-- Its derivatives along the flows. -/
noncomputable abbrev tr' (V : H3 → T3) (y : H3) (a : Fin 3) (x : H3) : T3 := D V (y * x) (fr a x)

lemma trd (h : CDiff 1 V) (y : H3) (a : Fin 3) (x : H3) : HasDerivAt (fun s => V (y * (flow a s * x))) (tr' V y a x) 0 :=
  (h.hasFlow y).deriv a x

lemma tendsto_tr {y : H3} (h : Continuous (tr V y)) : Tendsto (tr V y) (𝓝[≠] 1) (𝓝 (V y)) := by
  have h1 : Tendsto (tr V y) (𝓝 1) (𝓝 (V (y * 1))) := h.tendsto 1
  rw [mul_one] at h1
  exact h1.mono_left nhdsWithin_le_nhds

lemma sum_proj {f : H3 → T3} (hf : Integrable f vol) (i : Fin 3) : (∫ x, f x ∂vol) i = ∫ x, f x i ∂vol :=
  ((EuclideanSpace.proj (𝕜 := ℝ) i).integral_comp_comm hf).symm

lemma ker_zero (x : H3) : ker x 0 = 0 := by rw [← kerL_apply, map_zero]

lemma supp_of {E : Type*} [Zero E] {U : H3 → T3} (hU : HasCompactSupport U) {f : H3 → E} (h : ∀ x, U x = 0 → f x = 0) : HasCompactSupport f :=
  hU.mono fun x hx hx' => hx (h x hx')

/-- **No divergence.** -/
theorem sum_div (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) : div (conv kerL V) y = 0 := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have sU : HasCompactSupport (tr V y) := hasCompactSupport_mul hs y
  have sW : ∀ a, HasCompactSupport (tr' V y a) := (h.hasFlow y).hasCompactSupport flows sU
  have hK := fun a => integrable_apply locallyIntegrable_kerL (hW a) (sW a)
  have hB := integrable_apply locallyIntegrable_kerL hU sU
  have e : ∀ᵐ x ∂vol, ∑ a, ker' a x (tr V y x) (tr' V y a x) a = ∑ a, kerL x (tr' V y a x) a - 2 * kerL x (tr V y x) 2 := by
    filter_upwards [ae_ne 1] with x hx
    simpa only [kerL_apply] using sum_ker hx (fun a => tr' V y a x) (tr V y x)
  have pj : ∀ {f : H3 → T3} (i : Fin 3), Integrable f vol → Integrable (fun x => f x i) vol := fun i hf =>
    (EuclideanSpace.proj (𝕜 := ℝ) i).integrable_comp hf
  have hX : Integrable (fun x => ∑ a, kerL x (tr' V y a x) a) vol := integrable_finset_sum _ fun a _ => pj a (hK a)
  have hY : Integrable (fun x => 2 * kerL x (tr V y x) 2) vol := (pj 2 hB).const_mul 2
  have key := integral_sum (F := fun a x => ker x (tr V y x) a) (F' := fun a x => ker' a x (tr V y x) (tr' V y a x) a) (v₀ := 0)
    (fun a => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp_continuousOn (continuousOn_ker hU))
    (fun a => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp_continuousOn (continuousOn_ker' hU (hW a) a))
    (fun a x hx => ?_) (fun a => supp_of sU fun x hx => by beta_reduce; rw [hx, ker_zero]; rfl) ((hX.sub hY).congr (e.mono fun x hx => hx.symm)) ?_
  · have hs2 : ∫ x, (∑ a, kerL x (tr' V y a x) a - 2 * kerL x (tr V y x) 2) ∂vol =
        ∑ a, ∫ x, kerL x (tr' V y a x) a ∂vol - 2 * ∫ x, kerL x (tr V y x) 2 ∂vol := by
      refine (integral_sub hX hY).trans ?_
      rw [integral_const_mul]
      congr 1
      exact integral_finset_sum _ fun a _ => pj a (hK a)
    rw [integral_congr_ae e, hs2, neg_zero] at key
    rw [div_eq, ← key]
    congr 1
    · refine Finset.sum_congr rfl fun a _ => ?_
      rw [D_conv locallyIntegrable_kerL h hs]
      exact sum_proj (hK a) a
    · rw [← sum_proj hB 2]; rfl
  · have := hasDerivAt_coord' (hasDerivAt_ker a hx (trd h y a x)) a
    simpa only [flow_zero] using this
  · refine tendsto_const_nhds.congr fun x => ?_
    have : ∑ a, hy x a * ker x (tr V y x) a = 0 := by
      simp only [Fin.sum_univ_three, ker, PiLp.smul_apply, smul_eq_mul, cross_apply3]
      simp; ring
    simp only [smul_eq_mul]
    rw [this, mul_zero]

/-- **Maxwell's equation**, with the potential in the form of `conv_pot`. -/
theorem sum_maxwell (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) :
    curl (conv kerL V) y - grad (conv (dotL kq) V) y = (4 * π) • V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have sU : HasCompactSupport (tr V y) := hasCompactSupport_mul hs y
  have sW : ∀ a, HasCompactSupport (tr' V y a) := (h.hasFlow y).hasCompactSupport flows sU
  have hK := fun a => integrable_apply locallyIntegrable_kerL (hW a) (sW a)
  have hQ := fun a => integrable_apply locallyIntegrable_dotL (hW a) (sW a)
  have hB := integrable_apply locallyIntegrable_kerL hU sU
  have hK' : ∀ a, Integrable (fun x => cross (bas a) (kerL x (tr' V y a x))) vol := fun a => (crossL (bas a)).integrable_comp (hK a)
  have hQ' : ∀ a, Integrable (fun x => dotL kq x (tr' V y a x) • bas a) vol := fun a => (hQ a).smul_const _
  let F' : Fin 3 → H3 → T3 := fun a x => cross (bas a) (ker' a x (tr V y x) (tr' V y a x)) -
    ((kq' (ch x) * hy x a) * inner ℝ (gch x) (tr V y x) +
        kq (ch x) * (inner ℝ (gch' a x) (tr V y x) + inner ℝ (gch x) (tr' V y a x))) • bas a
  have e : ∀ᵐ x ∂vol, ∑ a, F' a x =
      ∑ a, (cross (bas a) (kerL x (tr' V y a x)) - dotL kq x (tr' V y a x) • bas a) + crossL.flip e (kerL x (tr V y x)) := by
    filter_upwards [ae_ne 1] with x hx
    simpa only [kerL_apply] using sum_curl hx (fun a => tr' V y a x) (tr V y x)
  have hX : Integrable (fun x => ∑ a, (cross (bas a) (kerL x (tr' V y a x)) - dotL kq x (tr' V y a x) • bas a)) vol :=
    integrable_finset_sum _ fun a _ => (hK' a).sub (hQ' a)
  have hY : Integrable (fun x => crossL.flip H3.e (kerL x (tr V y x))) vol := (crossL.flip H3.e).integrable_comp hB
  have cg : Continuous fun x => (inner ℝ (gch x) (tr V y x) : ℝ) := continuous_gch.inner hU
  have key := integral_sum (F := fun a x => cross (bas a) (ker x (tr V y x)) - (kq (ch x) * inner ℝ (gch x) (tr V y x)) • bas a)
    (F' := F') (v₀ := -((4 * π) • V y)) (fun a => ?_) (fun a => ?_) (fun a x hx => ?_) (fun a => supp_of sU fun x hx => ?_)
    ((hX.add hY).congr (e.mono fun x hx => hx.symm)) ?_
  · have hs' : ∫ x, (∑ a, (cross (bas a) (kerL x (tr' V y a x)) - dotL kq x (tr' V y a x) • bas a) + crossL.flip H3.e (kerL x (tr V y x))) ∂vol =
        ∑ a, (∫ x, cross (bas a) (kerL x (tr' V y a x)) ∂vol - (∫ x, dotL kq x (tr' V y a x) ∂vol) • bas a) +
          cross (∫ x, kerL x (tr V y x) ∂vol) H3.e := by
      refine (integral_add hX hY).trans ?_
      rw [(crossL.flip H3.e).integral_comp_comm hB]
      congr 1
      refine (integral_finset_sum _ fun a _ => (hK' a).sub (hQ' a)).trans (Finset.sum_congr rfl fun a _ => ?_)
      exact (integral_sub (hK' a) (hQ' a)).trans (by rw [integral_smul_const])
    rw [integral_congr_ae e, hs', neg_neg] at key
    rw [← key, curl_eq, add_sub_right_comm]
    congr 1
    rw [grad, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [D_conv locallyIntegrable_kerL h hs, D_conv locallyIntegrable_dotL h hs]
    congr 1
    exact ((crossL (bas a)).integral_comp_comm (hK a)).symm
  · exact ((crossL (bas a)).continuous.comp_continuousOn (continuousOn_ker hU)).sub
      ((continuousOn_kq.mul cg.continuousOn).smul continuousOn_const)
  · refine ((crossL (bas a)).continuous.comp_continuousOn (continuousOn_ker' hU (hW a) a)).sub (ContinuousOn.smul ?_ continuousOn_const)
    exact ((continuousOn_kq'.mul (continuous_hy_apply a).continuousOn).mul cg.continuousOn).add
      (continuousOn_kq.mul (((continuous_gch' a).inner hU).add (continuous_gch.inner (hW a))).continuousOn)
  · have h1 := (crossL (bas a)).hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hasDerivAt_ker a hx (trd h y a x))
    have h2 := ((hasDerivAt_comp_ch a (hasDerivAt_kq (one_lt_ch hx))).mul ((hasDerivAt_gch a x).inner ℝ (trd h y a x))).smul_const (bas a)
    refine (h1.sub h2).congr_deriv ?_
    simp only [flow_zero, F', crossL_apply]
    congr 3; ring
  · beta_reduce
    rw [hx, ker_zero, inner_zero_right, mul_zero, zero_smul, sub_zero, ← crossL_apply, map_zero]
  · -- the flux
    have e2 : ∀ x, ∑ a, hy x a • (cross (bas a) (ker x (tr V y x)) - (kq (ch x) * inner ℝ (gch x) (tr V y x)) • bas a) =
        (kq (ch x) * (ch x ^ 2 - 1)) • -(dhy x (tr V y x)) + (kq (ch x) * (ch x ^ 2 - 1)) • ((1 - ch x) • dhy x (tr V y x)
          + (inner ℝ (gch x) (tr V y x) : ℝ) • hy x) := fun x => by
      have h2 := t_mul x
      have h3 := ch_sq x
      generalize tr V y x = v at *
      refine PiLp.ext fun i => ?_
      simp only [Fin.sum_univ_three, inner3, ker, kp, dhy, gch, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, PiLp.neg_apply,
        smul_eq_mul, cross_apply3, bas_apply]
      generalize kq (ch x) = q at *
      generalize ch x = c at *
      generalize hy x = Y at *
      generalize x.t = t at *
      fin_cases i <;> simp <;> grind
    have t1 : Tendsto (fun x => dhy x (tr V y x)) (𝓝[≠] 1) (𝓝 (V y)) := by
      have := tendsto_of_continuous (continuous_dhy hU)
      simpa only [dhy_one, tr, mul_one] using this
    have t2 : Tendsto (fun x => (1 - ch x) • dhy x (tr V y x) + (inner ℝ (gch x) (tr V y x) : ℝ) • hy x) (𝓝[≠] 1) (𝓝 0) := by
      have := tendsto_of_continuous (((continuous_const (y := (1 : ℝ))).sub continuous_ch |>.smul (continuous_dhy hU)).add
        (cg.smul continuous_hy))
      simpa [ch_one, gch_one, hy_one] using this
    have T := (t1.neg.add t2).const_smul (4 * π)
    rw [add_zero, smul_neg] at T
    refine T.congr' (eventually_mem_nhdsWithin.mono fun x hx => ?_)
    beta_reduce
    rw [e2 x, ← smul_add, smul_smul, flux_kq hx]

/-- **The potential is a convolution.** -/
theorem conv_pot (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) : pot V y = -(1 / (4 * π)) * conv (dotL kq) V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have sU : HasCompactSupport (tr V y) := hasCompactSupport_mul hs y
  have hdiv : Continuous fun x => div V (y * x) := by
    simp only [div_eq]
    exact (continuous_finset_sum _ fun a _ => continuous_coord
      (h.continuous_D.comp ((continuous_const.mul continuous_id).prodMk continuous_const)) a).sub
      (continuous_const.mul (continuous_coord hU 2))
  have hkf : ∀ x : H3, kf (ch x) = ch x * ((ch x ^ 2 - 1) * kq (ch x)) := fun x => rfl
  have ckf : ContinuousOn (fun x => kf (ch x)) {1}ᶜ :=
    continuous_ch.continuousOn.mul (((continuous_ch.pow 2).sub continuous_const).continuousOn.mul continuousOn_kq)
  let F' : Fin 3 → H3 → ℝ := fun a x => -kq (ch x) * hy x a * rot x (tr V y x) a + kf (ch x) * rot' a x (tr V y x) (tr' V y a x) a
  have hdiv0 : ∀ x, div V (y * x) = ∑ a, rot x (tr' V y a x) a - 2 * V (y * x) 2 := fun x => by
    rw [div_eq, ← sum_rot_conj x fun a => D V (y * x) (bas a)]
    congr 1
    exact Finset.sum_congr rfl fun a _ => by rw [← D_eq_sum]
  have e : ∀ x, ∑ a, F' a x = kf (ch x) * div V (y * x) - dotL kq x (tr V y x) := fun x => by
    have h1 := sum_rot (x := x) (fun a => tr' V y a x) (tr V y x)
    have h2 := inner_rot (x := x) (tr V y x)
    rw [← hdiv0] at h1
    rw [dotL_apply, ← h1, ← h2]
    simp only [F', Fin.sum_univ_three]; ring
  have sW : ∀ a, HasCompactSupport (tr' V y a) := (h.hasFlow y).hasCompactSupport flows sU
  have sdiv : HasCompactSupport fun x => div V (y * x) := by
    simp only [hdiv0]
    refine HasCompactSupport.sub ?_ (supp_of sU fun x hx => by rw [show V (y * x) = 0 from hx]; simp)
    simp only [Fin.sum_univ_three]
    have : ∀ a, HasCompactSupport fun x => rot x (tr' V y a x) a := fun a => supp_of (sW a) fun x hx => by
      rw [hx]; fin_cases a <;> simp [rot]
    exact ((this 0).add (this 1)).add (this 2)
  have ikf : LocallyIntegrable (fun x => kf (ch x)) vol := by
    refine locallyIntegrable_of_bound (g := fun x => ch x * ‖hy x‖) (aesm_of_continuousOn ckf) (continuous_ch.mul continuous_hy.norm) fun x hx => ?_
    rw [hkf, ← norm_hy_sq, Real.norm_of_nonneg (mul_nonneg (ch_pos x).le (mul_nonneg (sq_nonneg _) (kq_pos hx).le))]
    refine le_of_eq ?_
    calc _ = ch x * ‖hy x‖ * (kq (ch x) * ‖hy x‖ ^ 3) := by ring
      _ = _ := by rw [kq_mul hx, mul_one]
  have i1 : Integrable (fun x => kf (ch x) * div V (y * x)) vol := by
    refine integrable_apply (K := fun x => kf (ch x) • ContinuousLinearMap.id ℝ ℝ) (fun x => ?_) hdiv sdiv
    obtain ⟨U, hU, h⟩ := ikf x
    exact ⟨U, hU, h.smul_const _⟩
  have i2 := integrable_apply locallyIntegrable_dotL hU sU
  have hr' := fun a => continuous_rot' hU (hW a) a
  have key := integral_sum (F := fun a x => kf (ch x) * rot x (tr V y x) a) (F' := F') (v₀ := 0) (fun a => ?_) (fun a => ?_)
    (fun a x hx => ?_) (fun a => supp_of sU fun x hx => ?_) (by simpa only [e] using i1.sub i2) ?_
  · simp only [e] at key
    rw [integral_sub i1 i2, neg_zero, sub_eq_zero] at key
    rw [pot_eq, key]; rfl
  · exact ckf.mul (continuous_coord (continuous_rot hU) a).continuousOn
  · exact ((continuousOn_kq.neg.mul (continuous_hy_apply a).continuousOn).mul (continuous_coord (continuous_rot hU) a).continuousOn).add
      (ckf.mul (continuous_coord (hr' a) a).continuousOn)
  · refine ((hasDerivAt_comp_ch a (hasDerivAt_kf (one_lt_ch hx))).mul
      (hasDerivAt_coord' (hasDerivAt_rot a x (trd h y a x)) a)).congr_deriv ?_
    simp only [flow_zero, F']
  · beta_reduce
    rw [hx]; fin_cases a <;> simp [rot]
  · have t2 := tendsto_of_continuous (continuous_ch.mul (continuous_gch.inner hU) : Continuous fun x => ch x * (inner ℝ (gch x) (tr V y x) : ℝ))
    rw [gch_one, inner_zero_left, mul_zero] at t2
    have T := t2.const_mul (4 * π)
    rw [mul_zero] at T
    refine T.congr' (eventually_mem_nhdsWithin.mono fun x hx => ?_)
    have h2 := inner_rot (x := x) (tr V y x)
    beta_reduce
    rw [← h2, ← flux_kq hx, hkf]; simp only [Fin.sum_univ_three, smul_eq_mul]; ring

/-- **The integral vanishes on gradients.** -/
theorem conv_grad {f : H3 → ℝ} (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) (hc : Continuous V) (hs : HasCompactSupport V) (hsf : HasCompactSupport f)
    (y : H3) : conv kerL V y = 0 := by
  have hU := (h.hasFlow y).cont
  have hW := (h.hasFlow y).cont'
  have sU := hasCompactSupport_mul hsf y
  have e : ∀ x, x ≠ 1 → ∑ a, (f (y * x) • ker' a x (row a x) (row' a a x) + (D f (y * x) (fr a x) : ℝ) • ker x (row a x)) =
      kerL x (V (y * x)) := fun x hx => by
    rw [Finset.sum_add_distrib, ← Finset.smul_sum, sum_ker_row hx, smul_zero, zero_add, kerL_apply, hV, grad,
      ← sum_ker_conj x fun a => D f (y * x) (bas a)]
    exact Finset.sum_congr rfl fun a _ => by rw [D_eq_sum]
  have key := integral_sum (F := fun a x => f (y * x) • ker x (row a x))
    (F' := fun a x => f (y * x) • ker' a x (row a x) (row' a a x) + (D f (y * x) (fr a x) : ℝ) • ker x (row a x)) (v₀ := 0)
    (fun a => hU.continuousOn.smul (continuousOn_ker (continuous_row a)))
    (fun a => (hU.continuousOn.smul (continuousOn_ker' (continuous_row a) (continuous_row' a a) a)).add
      ((hW a).continuousOn.smul (continuousOn_ker (continuous_row a)))) (fun a x hx => ?_) (fun a => sU.smul_right)
    ((integrable_apply locallyIntegrable_kerL (hc.comp (continuous_const.mul continuous_id)) (hasCompactSupport_mul hs y)).congr
      ((ae_ne 1).mono fun x hx => (e x hx).symm)) ?_
  · rw [neg_zero, integral_congr_ae ((ae_ne 1).mono e)] at key
    exact key
  · have := ((h.hasFlow y).deriv a x).smul (hasDerivAt_ker a hx (hasDerivAt_row a a x))
    simpa only [flow_zero] using this
  · refine tendsto_const_nhds.congr fun x => ?_
    have h2 := t_mul x
    have h3 := ch_sq x
    have : ∑ a, hy x a • f (y * x) • ker x (row a x) = 0 := by
      refine PiLp.ext fun i => ?_
      simp only [Fin.sum_univ_three, ker, dhy, row, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, PiLp.zero_apply]
      generalize kp (ch x) = p at *
      generalize ch x = c at *
      generalize hy x = Y at *
      generalize x.t = t at *
      fin_cases i <;> simp <;> grind
    rw [this, smul_zero]

end QOU.FluidDynamics.H3
