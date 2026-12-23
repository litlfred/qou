import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated

/-!
# Properties of the Biot–Savart integral on the 3-sphere

For `V` of class `C¹`: `div BS(V) = 0`, `curl BS(V) = V - ∇ pot(V)`, `BS(∇f) = 0`, and the two formulas for `BS` agree.

Archimedean step: T3 the equations of magnetostatics on `S³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

/-- `z ↦ V(y z)`. -/
noncomputable abbrev tr (V : S3 → T3) (y : S3) (z : S3) : T3 := V (y * z)

/-- Its derivatives along the flows. -/
noncomputable abbrev tr' (V : S3 → T3) (y : S3) (a : Fin 3) (z : S3) : T3 := D V (y * z) (rot z⁻¹ (bas a))

lemma trd (h : CDiff 1 V) (y : S3) (a : Fin 3) (z : S3) : HasDerivAt (fun s => V (y * (flow a s * z))) (tr' V y a z) 0 :=
  (h.hasFlow y).deriv a z

lemma tendsto_tr {y : S3} (h : Continuous (tr V y)) : Tendsto (tr V y) (𝓝[≠] 1) (𝓝 (V y)) := by
  have h1 : Tendsto (tr V y) (𝓝 1) (𝓝 (V (y * 1))) := h.tendsto 1
  rw [mul_one] at h1
  exact h1.mono_left nhdsWithin_le_nhds

lemma sum_proj {f : S3 → T3} (hf : Integrable f vol) (i : Fin 3) : (∫ z, f z ∂vol) i = ∫ z, f z i ∂vol :=
  ((EuclideanSpace.proj (𝕜 := ℝ) i).integral_comp_comm hf).symm

/-- **No divergence.** -/
theorem sum_div (h : CDiff 1 V) (y : S3) : div (conv (kerL 1) V) y = 0 := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have hK := fun a => integrable_apply (integrable_kerL 1) (hW a)
  have key := integral_sum (F := fun a z => ker 1 z (tr V y z) a) (F' := fun a z => ker' 1 a z (tr V y z) (tr' V y a z) a) (v₀ := 0)
    (fun a => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp_continuousOn (continuousOn_ker hU 1))
    (fun a => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp_continuousOn (continuousOn_ker' hU (hW a) 1 a))
    (fun a z hz => ?_) ?_ ?_
  · have e : ∀ᵐ z ∂vol, ∑ a, ker' 1 a z (tr V y z) (tr' V y a z) a = ∑ a, kerL 1 z (tr' V y a z) a := by
      filter_upwards [ae_ne 1] with z hz
      have := sum_ker hz (fun a => tr' V y a z) (tr V y z)
      simpa [bas, EuclideanSpace.inner_single_left, kerL_apply] using this
    have hs : ∫ z, ∑ a, kerL 1 z (tr' V y a z) a ∂vol = ∑ a, ∫ z, kerL 1 z (tr' V y a z) a ∂vol :=
      integral_finset_sum _ fun a _ => (EuclideanSpace.proj (𝕜 := ℝ) a).integrable_comp (hK a)
    rw [integral_congr_ae e, hs, neg_zero] at key
    rw [div_eq, ← key]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [D_conv (integrable_kerL 1) h]
    exact sum_proj (hK a) a
  · have := hasDerivAt_coord' (hasDerivAt_ker 1 a hz (trd h y a z)) a
    simpa only [flow_zero] using this
  · have e : (fun z => ∑ a, kerL 1 z (tr' V y a z) a) =ᵐ[vol] fun z => ∑ a, ker' 1 a z (tr V y z) (tr' V y a z) a := by
      filter_upwards [ae_ne 1] with z hz
      have := sum_ker hz (fun a => tr' V y a z) (tr V y z)
      simpa [bas, EuclideanSpace.inner_single_left, kerL_apply] using this.symm
    exact (integrable_finset_sum _ fun a _ => (EuclideanSpace.proj (𝕜 := ℝ) a).integrable_comp (hK a)).congr e
  · refine tendsto_const_nhds.congr fun z => ?_
    have : ∑ a, -im z a * ker 1 z (tr V y z) a = 0 := by
      simp only [Fin.sum_univ_three, ker, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
      simp; ring
    simp only [smul_eq_mul]
    rw [this, mul_zero]

lemma cont_dot {f g : S3 → T3} (hf : Continuous f) (hg : Continuous g) : Continuous fun z => (inner ℝ (f z) (g z) : ℝ) := hf.inner hg

/-- **Maxwell's equation**, with the potential in the form of `conv_pot`. -/
theorem sum_maxwell (h : CDiff 1 V) (y : S3) :
    curl (conv (kerL 1) V) y - grad (conv (dotL kQ) V) y = (4 * π ^ 2) • V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have hK := fun a => integrable_apply (integrable_kerL 1) (hW a)
  have hQ := fun a => integrable_apply integrable_Q (hW a)
  have hB := integrable_apply (integrable_kerL 1) hU
  have hK' : ∀ a, Integrable (fun z => cross (bas a) (kerL 1 z (tr' V y a z))) vol := fun a => (crossL (bas a)).integrable_comp (hK a)
  have hQ' : ∀ a, Integrable (fun z => dotL kQ z (tr' V y a z) • bas a) vol := fun a => (hQ a).smul_const _
  let F' : Fin 3 → S3 → T3 := fun a z => cross (bas a) (ker' 1 a z (tr V y z) (tr' V y a z)) -
    (((2 * kP (re z) + re z * kP' (re z)) * -im z a) * inner ℝ (im z) (tr V y z) +
        kQ (re z) * (inner ℝ (im' a z) (tr V y z) + inner ℝ (im z) (tr' V y a z))) • bas a
  have e : ∀ᵐ z ∂vol, ∑ a, F' a z =
      ∑ a, (cross (bas a) (kerL 1 z (tr' V y a z)) - dotL kQ z (tr' V y a z) • bas a) - (2 : ℝ) • kerL 1 z (tr V y z) := by
    filter_upwards [ae_ne 1] with z hz
    exact sum_curl hz (fun a => tr' V y a z) (tr V y z)
  have hi := (integrable_finset_sum Finset.univ fun a _ => (hK' a).sub (hQ' a)).sub (hB.smul (2 : ℝ))
  have key := integral_sum (F := fun a z => cross (bas a) (ker 1 z (tr V y z)) - (kQ (re z) * inner ℝ (im z) (tr V y z)) • bas a)
    (F' := F') (v₀ := -((4 * π ^ 2) • V y)) (fun a => ?_) (fun a => ?_) (fun a z hz => ?_) (hi.congr (e.mono fun z hz => hz.symm)) ?_
  · have hs : ∫ z, (∑ a, (cross (bas a) (kerL 1 z (tr' V y a z)) - dotL kQ z (tr' V y a z) • bas a) - (2 : ℝ) • kerL 1 z (tr V y z)) ∂vol =
        ∑ a, (∫ z, cross (bas a) (kerL 1 z (tr' V y a z)) ∂vol - (∫ z, dotL kQ z (tr' V y a z) ∂vol) • bas a) -
          (2 : ℝ) • ∫ z, kerL 1 z (tr V y z) ∂vol := by
      have hX : Integrable (fun z => ∑ a, (cross (bas a) (kerL 1 z (tr' V y a z)) - dotL kQ z (tr' V y a z) • bas a)) vol :=
        integrable_finset_sum _ fun a _ => (hK' a).sub (hQ' a)
      have hY : Integrable (fun z => (2 : ℝ) • kerL 1 z (tr V y z)) vol := hB.smul (2 : ℝ)
      refine (integral_sub hX hY).trans ?_
      rw [integral_smul]
      congr 1
      refine (integral_finset_sum _ fun a _ => (hK' a).sub (hQ' a)).trans (Finset.sum_congr rfl fun a _ => ?_)
      exact (integral_sub (hK' a) (hQ' a)).trans (by rw [integral_smul_const])
    rw [integral_congr_ae e, hs, neg_neg] at key
    rw [← key, curl_eq, sub_right_comm]
    congr 1
    rw [grad, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [D_conv (integrable_kerL 1) h, D_conv integrable_Q h]
    congr 1
    exact ((crossL (bas a)).integral_comp_comm (hK a)).symm
  · exact ((crossL (bas a)).continuous.comp_continuousOn (continuousOn_ker hU 1)).sub
      ((continuousOn_kQ.mul (cont_dot continuous_im hU).continuousOn).smul continuousOn_const)
  · refine ((crossL (bas a)).continuous.comp_continuousOn (continuousOn_ker' hU (hW a) 1 a)).sub (ContinuousOn.smul ?_ continuousOn_const)
    exact ((((continuousOn_const.mul continuousOn_kP).add (continuous_re.continuousOn.mul continuousOn_kP')).mul
      (continuous_im_apply a).neg.continuousOn).mul (cont_dot continuous_im hU).continuousOn).add
      (continuousOn_kQ.mul ((cont_dot (continuous_im' a) hU).add (cont_dot continuous_im (hW a))).continuousOn)
  · have h1 := (crossL (bas a)).hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hasDerivAt_ker 1 a hz (trd h y a z))
    have h2 := ((hasDerivAt_comp_re a (hasDerivAt_kQ (re_lt hz))).mul ((hasDerivAt_im a z).inner ℝ (trd h y a z))).smul_const (bas a)
    refine (h1.sub h2).congr_deriv ?_
    simp only [flow_zero, F', crossL_apply]
    congr 3; ring
  · have e2 : ∀ z, z ≠ 1 → ∑ a, -im z a • (cross (bas a) (ker 1 z (tr V y z)) - (kQ (re z) * inner ℝ (im z) (tr V y z)) • bas a) =
        kJ (re z) • (re z ^ 2 • tr V y z + re z • cross (im z) (tr V y z) + (inner ℝ (im z) (tr V y z) : ℝ) • im z) +
          (re z • tr V y z + cross (im z) (tr V y z)) := fun z hz => by
      have r1 := rel_p hz
      have r3 := re_im z
      generalize tr V y z = v at *
      refine PiLp.ext fun i => ?_
      simp only [Fin.sum_univ_three, inner3, ker, kQ, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3,
        bas_apply]
      generalize kP (re z) = p at *
      generalize kJ (re z) = j at *
      generalize re z = c at *
      generalize im z = Z at *
      fin_cases i <;> simp <;> grind
    have t1 := tendsto_tr hU
    have t2 : Tendsto (fun z => cross (im z) (tr V y z)) (𝓝[≠] 1) (𝓝 0) := by
      have := (continuous_cross.tendsto (0, V y)).comp (tendsto_im.prodMk_nhds t1)
      rwa [show cross (0 : T3) (V y) = 0 by ext i; simp [cross_apply3]] at this
    have t3 : Tendsto (fun z => (inner ℝ (im z) (tr V y z) : ℝ)) (𝓝[≠] 1) (𝓝 0) := by
      have := Filter.Tendsto.inner (𝕜 := ℝ) tendsto_im t1
      rwa [inner_zero_left] at this
    have T := (tendsto_flux_J.smul ((((tendsto_re.pow 2).smul t1).add (tendsto_re.smul t2)).add (t3.smul tendsto_im))).add
      (tendsto_flux_inv.smul ((tendsto_re.smul t1).add t2))
    simp only [one_pow, one_smul, smul_zero, add_zero, zero_smul, neg_smul] at T
    refine T.congr' (eventually_mem_nhdsWithin.mono fun z hz => ?_)
    beta_reduce
    rw [e2 z hz]
    simp only [smul_add, smul_smul, mul_assoc]

lemma integrable_cJ : Integrable (fun z => re z * kJ (re z)) vol := by
  refine integrable_of_bound (C := π) (aesm_of_continuousOn (continuous_re.continuousOn.mul continuousOn_kJ)) fun z h1 h => ?_
  have a := J_mul h1 h
  have b := norm_im_le z
  have c := norm_nonneg (im z)
  have d : |re z| ≤ 1 := abs_le.2 ⟨neg_one_le_re z, re_le z⟩
  rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_J h1]
  calc |re z| * kJ (re z) * ‖im z‖ ^ 2 = |re z| * ‖im z‖ * (kJ (re z) * ‖im z‖) := by ring
    _ ≤ 1 * 1 * π := by gcongr; exact mul_nonneg (zero_le_one.trans (one_le_J h1)) c
    _ = π := by ring

lemma continuous_rot' {U W : S3 → T3} (hU : Continuous U) (hW : Continuous W) (a : Fin 3) : Continuous fun z => rot' a z (U z) (W z) := by
  have c1 := continuous_re
  have c2 := continuous_im
  have c3 := continuous_im_apply a
  have c4 := continuous_crossC c2 hU
  have c5 := (continuous_crossC (continuous_im' a) hU).add (continuous_crossC c2 hW)
  have c7 := (cont_dot (continuous_im' a) hU).add (cont_dot c2 hW)
  have c8 : Continuous fun z => 2 * re z ^ 2 - 1 := by fun_prop
  have c9 : Continuous fun z => -(4 * re z * im z a) := by fun_prop
  exact ((((c9.smul hU).add (c8.smul hW)).add ((continuous_const.mul c3.neg).smul c4)).add ((continuous_const.mul c1).smul c5)).add
    ((continuous_const.mul c7).smul c2) |>.add ((continuous_const.mul (cont_dot c2 hU)).smul (continuous_im' a))

/-- **The potential is a convolution.** -/
theorem conv_pot (h : CDiff 1 V) (y : S3) : pot V y = -(1 / (4 * π ^ 2)) * conv (dotL kQ) V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have hrot : ∀ {W : S3 → T3}, Continuous W → Continuous fun z => rot z (W z) := fun {W} hW =>
    continuous_rot.comp (f := fun z : S3 => (z, W z)) (continuous_id.prodMk hW)
  have hdiv : Continuous fun z => div V (y * z) := by
    simp only [div_eq]
    exact continuous_finset_sum _ fun a _ => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp
      (h.continuous_D.comp ((continuous_const.mul continuous_id).prodMk continuous_const))
  let F' : Fin 3 → S3 → ℝ := fun a z => (kJ (re z) + re z * kP (re z)) * -im z a * rot z (tr V y z) a +
    re z * kJ (re z) * rot' a z (tr V y z) (tr' V y a z) a
  have e : ∀ z, ∑ a, F' a z = re z * kJ (re z) * div V (y * z) - dotL kQ z (tr V y z) := fun z => by
    have h1 := sum_rot (z := z) (fun a => tr' V y a z) (tr V y z)
    have h2 := inner_rot (z := z) (tr V y z)
    have h3 := sum_rot_conj z fun a => D V (y * z) (bas a)
    have h4 : ∑ a, rot z (tr' V y a z) a = div V (y * z) := by
      rw [div_eq, ← h3]; exact Finset.sum_congr rfl fun a _ => by rw [← D_eq_sum]
    rw [h4] at h1
    rw [dotL_apply, ← h1, ← h2, kQ]
    simp only [F', Fin.sum_univ_three]; ring
  have i1 : Integrable (fun z => re z * kJ (re z) * div V (y * z)) vol := by
    exact integrable_apply (K := fun z => (re z * kJ (re z)) • ContinuousLinearMap.id ℝ ℝ) (integrable_cJ.smul_const _) hdiv
  have i2 := integrable_apply integrable_Q hU
  have hr' := fun a => continuous_rot' hU (hW a) a
  have key := integral_sum (F := fun a z => re z * kJ (re z) * rot z (tr V y z) a) (F' := F') (v₀ := 0) (fun a => ?_) (fun a => ?_)
    (fun a z hz => ?_) (by simpa only [e] using i1.sub i2) ?_
  · simp only [e] at key
    rw [integral_sub i1 i2, neg_zero, sub_eq_zero] at key
    rw [pot_eq, key]; rfl
  · exact (continuous_re.continuousOn.mul continuousOn_kJ).mul
      ((EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (hrot hU)).continuousOn
  · exact (((continuousOn_kJ.add (continuous_re.continuousOn.mul continuousOn_kP)).mul (continuous_im_apply a).neg.continuousOn).mul
      ((EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (hrot hU)).continuousOn).add
      ((continuous_re.continuousOn.mul continuousOn_kJ).mul ((EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp (hr' a)).continuousOn)
  · refine (((hasDerivAt_re a z).mul (hasDerivAt_comp_re a (hasDerivAt_kJ (re_lt hz)))).mul
      (hasDerivAt_coord' (hasDerivAt_rot a z (trd h y a z)) a)).congr_deriv ?_
    simp only [flow_zero, F', Pi.mul_apply]; ring
  · have t1 := tendsto_tr hU
    have t3 : Tendsto (fun z => (inner ℝ (im z) (tr V y z) : ℝ)) (𝓝[≠] 1) (𝓝 0) := by
      have := Filter.Tendsto.inner (𝕜 := ℝ) tendsto_im t1
      rwa [inner_zero_left] at this
    have T := tendsto_flux_J.mul (tendsto_re.mul t3).neg
    simp only [mul_zero, neg_zero] at T
    refine T.congr fun z => ?_
    have h2 := inner_rot (z := z) (tr V y z)
    rw [← h2]; simp only [Fin.sum_univ_three, smul_eq_mul]; ring

/-- **The integral vanishes on gradients.** -/
theorem conv_grad {f : S3 → ℝ} (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) (hc : Continuous V) (y : S3) : conv (kerL 1) V y = 0 := by
  have hU := (h.hasFlow y).cont
  have hW := (h.hasFlow y).cont'
  have cb : ∀ a : Fin 3, Continuous fun _ : S3 => bas a := fun a => continuous_const
  have e : ∀ z, z ≠ 1 → ∑ a, (f (y * z) • ker' (-1) a z (bas a) 0 + (D f (y * z) (rot z⁻¹ (bas a)) : ℝ) • ker (-1) z (bas a)) =
      kerL 1 z (V (y * z)) := fun z hz => by
    rw [Finset.sum_add_distrib, ← Finset.smul_sum, sum_ker_bas hz, smul_zero, zero_add, kerL_apply, hV, grad,
      ← sum_ker_conj z fun a => D f (y * z) (bas a)]
    exact Finset.sum_congr rfl fun a _ => by rw [D_eq_sum]
  have key := integral_sum (F := fun a z => f (y * z) • ker (-1) z (bas a))
    (F' := fun a z => f (y * z) • ker' (-1) a z (bas a) 0 + (D f (y * z) (rot z⁻¹ (bas a)) : ℝ) • ker (-1) z (bas a)) (v₀ := 0)
    (fun a => hU.continuousOn.smul (continuousOn_ker (cb a) (-1)))
    (fun a => (hU.continuousOn.smul (continuousOn_ker' (cb a) continuous_const (-1) a)).add
      ((hW a).continuousOn.smul (continuousOn_ker (cb a) (-1)))) (fun a z hz => ?_)
    ((integrable_apply (integrable_kerL 1) (hc.comp (continuous_const.mul continuous_id))).congr
      ((ae_ne 1).mono fun z hz => (e z hz).symm)) ?_
  · rw [neg_zero, integral_congr_ae ((ae_ne 1).mono e)] at key
    exact key
  · have := ((h.hasFlow y).deriv a z).smul (hasDerivAt_ker (-1) a hz (hasDerivAt_const (0 : ℝ) (bas a)))
    simpa only [flow_zero] using this
  · refine tendsto_const_nhds.congr fun z => ?_
    have : ∑ a, -im z a • f (y * z) • ker (-1) z (bas a) = 0 := by
      refine PiLp.ext fun i => ?_
      simp only [Fin.sum_univ_three, ker, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply, PiLp.zero_apply]
      fin_cases i <;> simp <;> ring
    rw [this, smul_zero]

/-- **The two formulas agree.** -/
theorem sum_leftBS (h : CDiff 1 V) (y : S3) : leftBS V y = BS V y := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have hJ := fun a => integrable_apply integrable_J (hW a)
  have hB := integrable_apply (integrable_kerL 1) hU
  have hV : Integrable (tr V y) vol := integrable_of_continuous hU
  have hQ : Integrable (fun z => kQ (re z) • cross (im z) (tr V y z)) vol := by
    obtain ⟨C, hC⟩ := (HasCompactSupport.of_compactSpace (tr V y)).exists_bound_of_continuous hU
    have hC0 := (norm_nonneg _).trans (hC 1)
    refine integrable_of_bound (C := (π + 1) * (‖crossL‖ * C)) (aesm_of_continuousOn
      (continuousOn_kQ.smul (continuous_crossC continuous_im hU).continuousOn)) fun z h1 h2 => ?_
    have b1 : ‖cross (im z) (tr V y z)‖ ≤ ‖crossL‖ * ‖im z‖ * C :=
      (crossL.le_opNorm₂ (im z) (tr V y z)).trans (mul_le_mul_of_nonneg_left (hC z) (by positivity))
    rw [norm_smul, Real.norm_eq_abs]
    calc _ ≤ |kQ (re z)| * (‖crossL‖ * ‖im z‖ * C) * ‖im z‖ ^ 2 := by gcongr
      _ = |kQ (re z)| * ‖im z‖ * ‖im z‖ ^ 2 * (‖crossL‖ * C) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (abs_Q_mul h1 h2) (by positivity)
  have e : ∀ z, z ≠ 1 → ∑ a, (kP (re z) * -im z a * inner ℝ (im z) (tr V y z) +
        kJ (re z) * (inner ℝ (im' a z) (tr V y z) + inner ℝ (im z) (tr' V y a z))) • bas a =
      (kQ (re z) • cross (im z) (tr V y z) - tr V y z - kerL 1 z (tr V y z)) + ∑ a, dotL kJ z (tr' V y a z) • bas a := fun z hz => by
    rw [kerL_apply, ← sum_left hz, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← add_smul, dotL_apply]; congr 1; ring
  have i1 := (hQ.sub hV).sub hB
  have i2 := integrable_finset_sum (μ := vol) Finset.univ fun a _ => (hJ a).smul_const (bas a)
  have key := integral_sum (F := fun a z => (kJ (re z) * inner ℝ (im z) (tr V y z)) • bas a)
    (F' := fun a z => (kP (re z) * -im z a * inner ℝ (im z) (tr V y z) +
        kJ (re z) * (inner ℝ (im' a z) (tr V y z) + inner ℝ (im z) (tr' V y a z))) • bas a) (v₀ := 0)
    (fun a => (continuousOn_kJ.mul (cont_dot continuous_im hU).continuousOn).smul continuousOn_const)
    (fun a => (((continuousOn_kP.mul (continuous_im_apply a).neg.continuousOn).mul (cont_dot continuous_im hU).continuousOn).add
      (continuousOn_kJ.mul ((cont_dot (continuous_im' a) hU).add (cont_dot continuous_im (hW a))).continuousOn)).smul continuousOn_const)
    (fun a z hz => ?_) ((i1.add i2).congr ((ae_ne 1).mono fun z hz => (e z hz).symm)) ?_
  · have hs : ∫ z, ((kQ (re z) • cross (im z) (tr V y z) - tr V y z - kerL 1 z (tr V y z)) + ∑ a, dotL kJ z (tr' V y a z) • bas a) ∂vol =
        (∫ z, kQ (re z) • cross (im z) (tr V y z) ∂vol - ∫ z, tr V y z ∂vol - ∫ z, kerL 1 z (tr V y z) ∂vol) +
          ∑ a, (∫ z, dotL kJ z (tr' V y a z) ∂vol) • bas a := by
      refine (integral_add i1 i2).trans (congrArg₂ _ ((integral_sub (hQ.sub hV) hB).trans (by rw [← integral_sub hQ hV]; rfl)) ?_)
      refine (integral_finset_sum _ fun a _ => (hJ a).smul_const (bas a)).trans (Finset.sum_congr rfl fun a _ => ?_)
      exact integral_smul_const _ _
    rw [neg_zero, integral_congr_ae ((ae_ne 1).mono e), hs] at key
    have hg : grad (fun y => ∫ x, inner ℝ (V x)
        (deriv (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) (dist x y) • gradDist x y) ∂vol) y =
        (1 / (8 * π ^ 2)) • ∑ a, (∫ z, dotL kJ z (tr' V y a z) ∂vol) • bas a := by
      simp only [left_third, grad, Finset.smul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [← D_conv integrable_J h, smul_smul]
      congr 1
      have hc := (h.conv integrable_J).hasFDerivAt y
      exact congrArg (· (frame y.v (bas a))) (hc.const_mul (1 / (8 * π ^ 2))).fderiv
    have hv : ∫ x, V x ∂vol = ∫ z, tr V y z ∂vol := (integral_mul_left_eq_self V y).symm
    rw [leftBS, BS_eq, left_first, hg, hv]
    change _ = (1 / (4 * π ^ 2)) • ∫ z, kerL 1 z (tr V y z) ∂vol
    generalize ∑ a, (∫ z, dotL kJ z (tr' V y a z) ∂vol) • bas a = S at *
    have hS : S = -(∫ z, kQ (re z) • cross (im z) (tr V y z) ∂vol - ∫ z, tr V y z ∂vol - ∫ z, kerL 1 z (tr V y z) ∂vol) :=
      eq_neg_of_add_eq_zero_right key
    rw [hS]
    module
  · have h2 := ((hasDerivAt_comp_re a (hasDerivAt_kJ (re_lt hz))).mul ((hasDerivAt_im a z).inner ℝ (trd h y a z))).smul_const (bas a)
    refine h2.congr_deriv ?_
    simp only [flow_zero]
    congr 2; ring
  · have t1 := tendsto_tr hU
    have t3 : Tendsto (fun z => (inner ℝ (im z) (tr V y z) : ℝ)) (𝓝[≠] 1) (𝓝 0) := by
      have := Filter.Tendsto.inner (𝕜 := ℝ) tendsto_im t1
      rwa [inner_zero_left] at this
    have T := tendsto_flux_J.smul (t3.smul tendsto_im).neg
    simp only [smul_zero, neg_zero] at T
    refine T.congr fun z => ?_
    refine PiLp.ext fun i => ?_
    simp only [Fin.sum_univ_three, PiLp.add_apply, PiLp.smul_apply, PiLp.neg_apply, smul_eq_mul, bas_apply]
    fin_cases i <;> simp <;> ring

end QOU.FluidDynamics.S3
