import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique

/-!
# The Biot–Savart field of a field without divergence has finite energy

At the point `y`, take the space coordinates `Y` of the hyperboloid with `y` as the origin, `c = √(1 + |Y|²)`, and let `O`, `C` be those of
the base point. The kernel is `c/(c² - 1)^{3/2} · Y × ∂ᵥY`, of the order `1/c` for a general `v`. With `λ = c/C` and `μ = ∂ᵥc/C`,
`Y × ∂ᵥY = (Y - λ O) × (∂ᵥY - μ O) + (c²/C) O × ∂ᵥ(Y/c)`.
The first term is bounded on compact sets, uniformly in `y`. The integral of the derivative `∂ᵥ(Y/c)` is zero if `div V = 0`, and
`c³/(c² - 1)^{3/2} - 1` is of the order `1/c²`. So `|BS(V)(y)| ≤ const / cosh² d(y, 1)`, which is square integrable.

Archimedean step: T3 decay at infinity of the magnetic field on `H³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **A field without divergence is orthogonal to all gradients.** -/
theorem integral_dir (h : CDiff 1 V) (hs : HasCompactSupport V) (hd : ∀ x, div V x = 0) (y : H3) {g : H3 → T3} {g' : Fin 3 → H3 → T3}
    (hg : HasFlow flow g g') : ∫ x, ∑ a, rot x (V (y * x)) a • g' a x ∂vol = 0 := by
  have hV := h.hasFlow y
  have hf : ∀ a, HasFlow (fun _ : Unit => flow a) (fun x => rot x (V (y * x)) a • g x)
      fun _ x => rot x (V (y * x)) a • g' a x + rot' a x (V (y * x)) (D V (y * x) (fr a x)) a • g x := fun a =>
    ⟨(continuous_coord (continuous_rot hV.cont) a).smul hg.cont, fun _ => ((continuous_coord (continuous_rot hV.cont) a).smul (hg.cont' a)).add
      ((continuous_coord (continuous_rot' hV.cont (hV.cont' a) a) a).smul hg.cont), fun _ x => by
        have := (hasDerivAt_coord' (hasDerivAt_rot a x (hV.deriv a x)) a).smul (hg.deriv a x)
        simpa only [flow_zero] using this⟩
  have hfl : ∀ a, Flows fun _ : Unit => flow a := fun a => ⟨fun _ => flows.add a, fun _ => flows.cont a⟩
  have hsr : ∀ a, HasCompactSupport fun x => rot x (V (y * x)) a • g x := fun a => supp_of (hasCompactSupport_mul hs y) fun x hx => by
    rw [hx]; fin_cases a <;> simp [rot]
  have h1 : ∫ x, ∑ a, (rot x (V (y * x)) a • g' a x + rot' a x (V (y * x)) (D V (y * x) (fr a x)) a • g x) ∂vol = 0 :=
    (integral_finset_sum _ fun a _ => ((hf a).cont' ()).integrable_of_hasCompactSupport ((hf a).hasCompactSupport (hfl a) (hsr a) ())).trans
      (Finset.sum_eq_zero fun a _ => integral_flow (μ := vol) (hfl a) (hf a) (hsr a) ())
  rw [← h1]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  have h2 : ∑ a, rot x (D V (y * x) (fr a x)) a = ∑ a, D V (y * x) (bas a) a := by
    rw [← sum_rot_conj x fun a => D V (y * x) (bas a)]
    exact Finset.sum_congr rfl fun a _ => by rw [← D_eq_sum]
  beta_reduce
  rw [Finset.sum_add_distrib, ← Finset.sum_smul, sum_rot (fun a => D V (y * x) (fr a x)), h2, ← div_eq, hd, zero_smul, add_zero]

/-- The derivatives of `Y/c`. -/
noncomputable def kl' (a : Fin 3) (x : H3) : T3 := (ch x)⁻¹ • hy' a x - (hy x a / ch x ^ 2) • hy x

lemma hasFlow_kl : HasFlow flow (fun x => (ch x)⁻¹ • hy x) kl' where
  cont := (continuous_ch.inv₀ fun x => (ch_pos x).ne').smul continuous_hy
  cont' a := ((continuous_ch.inv₀ fun x => (ch_pos x).ne').smul (continuous_hy' a)).sub
    (((continuous_hy_apply a).div (continuous_ch.pow 2) fun x => pow_ne_zero 2 (ch_pos x).ne').smul continuous_hy)
  deriv a x := by
    have := ((hasDerivAt_ch a x).inv (by rw [flow_zero]; exact (ch_pos x).ne')).smul (hasDerivAt_hy a x)
    refine this.congr_deriv ?_
    simp only [flow_zero, kl', Pi.inv_apply]
    module

/-- `∂ᵥ(Y/c)`. -/
noncomputable def dkl (x : H3) (v : T3) : T3 := (ch x)⁻¹ • dhy x v - ((inner ℝ (gch x) v : ℝ) / ch x ^ 2) • hy x

lemma sum_kl (x : H3) (v : T3) : ∑ a, rot x v a • kl' a x = dkl x v := by
  have h2 := t_mul x
  have h3 := ch_sq x
  have h1 : ∑ a, rot x v a • hy' a x = dhy x v := by
    refine PiLp.ext fun i => ?_
    simp only [Fin.sum_univ_three, rot, hy', dhy, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
    generalize ch x = c at *
    generalize hy x = Y at *
    generalize x.t = t at *
    fin_cases i <;> simp <;> grind
  rw [dkl, ← h1, ← inner_rot]
  simp only [Fin.sum_univ_three, kl']
  module

/-- `∂ᵥY` has the length `√(|v|² + (∂ᵥc)²)`. -/
lemma dhy_sq (x : H3) (v : T3) : ‖dhy x v‖ ^ 2 = ‖v‖ ^ 2 + (inner ℝ (gch x) v : ℝ) ^ 2 := by
  have h2 := t_mul x
  have h3 := ch_sq x
  rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner3, inner3, inner3]
  simp only [dhy, gch]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  simp
  grind

/-- The law of cosines. -/
lemma ch_mul (y x : H3) : ch (y * x) = ch y⁻¹ * ch x - inner ℝ (hy y⁻¹) (hy x) := by
  have h1 := y.pos.ne'
  have h2 := x.pos.ne'
  rw [inner3]
  simp [ch, hy, mul_z, mul_t, inv_z, inv_t]
  field_simp
  ring

/-- Its derivative. -/
lemma dch_mul (y x : H3) (v : T3) :
    inner ℝ (gch (y * x)) v = ch y⁻¹ * inner ℝ (gch x) v - inner ℝ (hy y⁻¹) (dhy x v) := by
  have h1 := y.pos.ne'
  have h2 := x.pos.ne'
  rw [inner3, inner3, inner3]
  simp [ch, hy, gch, dhy, mul_z, mul_t, inv_z, inv_t]
  field_simp
  ring

lemma norm_cross_le (u v : T3) : ‖cross u v‖ ≤ ‖u‖ * ‖v‖ := by
  refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
  rw [mul_pow, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner3, inner3, inner3]
  simp only [cross_apply3]
  simp
  nlinarith [sq_nonneg (u 0 * v 0 + u 1 * v 1 + u 2 * v 2)]

/-- The decomposition of the kernel. -/
lemma cross_split (Y Z O : T3) {c C m : ℝ} (hc : c ≠ 0) :
    cross Y Z = cross (Y - (c / C) • O) (Z - (m / C) • O) + (c ^ 2 / C) • cross O (c⁻¹ • Z - (m / c ^ 2) • Y) := by
  refine PiLp.ext fun i => ?_
  simp only [PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  field_simp
  ring

section bounds

variable (y x : H3) (v : T3)

/-- The position relative to the base point is bounded. -/
lemma rel_sq : ‖hy x - (ch x / ch y⁻¹) • hy y⁻¹‖ ^ 2 = -1 + 2 * (ch x / ch y⁻¹) * ch (y * x) - (ch x / ch y⁻¹) ^ 2 := by
  have h1 := (ch_pos y⁻¹).ne'
  rw [norm_sub_sq_real, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs, norm_hy_sq, norm_hy_sq, real_inner_smul_right,
    real_inner_comm (hy y⁻¹) (hy x), ch_mul]
  field_simp
  ring

lemma rel_dsq : ‖dhy x v - (inner ℝ (gch x) v / ch y⁻¹) • hy y⁻¹‖ ^ 2 =
    ‖v‖ ^ 2 + 2 * (inner ℝ (gch x) v / ch y⁻¹) * inner ℝ (gch (y * x)) v - (inner ℝ (gch x) v / ch y⁻¹) ^ 2 := by
  have h1 := (ch_pos y⁻¹).ne'
  rw [norm_sub_sq_real, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs, norm_hy_sq, dhy_sq, real_inner_smul_right,
    real_inner_comm (hy y⁻¹) (dhy x v), dch_mul]
  field_simp
  ring

lemma rel_le : ‖hy x - (ch x / ch y⁻¹) • hy y⁻¹‖ ≤ ch (y * x) := by
  refine abs_le_of_sq_le_sq' ?_ (ch_pos _).le |>.2
  rw [rel_sq]; nlinarith [sq_nonneg (ch (y * x) - ch x / ch y⁻¹)]

lemma ch_inv_le : ch y⁻¹ ≤ 2 * ch (y * x) * ch x := by
  have h1 := ch_pos y⁻¹
  have h2 := ch_pos x
  have h3 := rel_sq y x
  have h4 : 1 ≤ 2 * (ch x / ch y⁻¹) * ch (y * x) := by nlinarith [sq_nonneg ‖hy x - (ch x / ch y⁻¹) • hy y⁻¹‖, sq_nonneg (ch x / ch y⁻¹)]
  have h5 : 2 * (ch x / ch y⁻¹) * ch (y * x) = 2 * ch (y * x) * ch x / ch y⁻¹ := by ring
  rwa [h5, le_div_iff₀ h1, one_mul] at h4

lemma dch_le : |(inner ℝ (gch x) v : ℝ)| ≤ ch x * ‖v‖ := by
  refine (abs_real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
  refine abs_le_of_sq_le_sq' ?_ (ch_pos _).le |>.2
  rw [norm_gch, norm_hy_sq]; linarith

lemma rel_dle : ‖dhy x v - (inner ℝ (gch x) v / ch y⁻¹) • hy y⁻¹‖ ≤ 2 * ch (y * x) * ‖v‖ := by
  refine abs_le_of_sq_le_sq' ?_ (by have := ch_pos (y * x); positivity) |>.2
  have h1 := dch_le (y * x) v
  have h2 := one_le_ch (y * x)
  have h3 : (inner ℝ (gch (y * x)) v : ℝ) ^ 2 ≤ (ch (y * x) * ‖v‖) ^ 2 := by rw [← sq_abs]; gcongr
  have h4 : ‖v‖ ^ 2 ≤ (ch (y * x) * ‖v‖) ^ 2 := by
    refine pow_le_pow_left₀ (norm_nonneg _) (le_mul_of_one_le_left (norm_nonneg _) h2) 2
  rw [rel_dsq]
  nlinarith [sq_nonneg ((inner ℝ (gch x) v / ch y⁻¹) - inner ℝ (gch (y * x)) v)]

lemma dkl_le : ‖dkl x v‖ ≤ 3 * ‖v‖ := by
  have h1 := dch_le x v
  have h2 := one_le_ch x
  have h0 := ch_pos x
  have h3 : ‖dhy x v‖ ≤ 2 * ch x * ‖v‖ := by
    refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
    have h3 : (inner ℝ (gch x) v : ℝ) ^ 2 ≤ (ch x * ‖v‖) ^ 2 := by rw [← sq_abs]; gcongr
    have h4 : ‖v‖ ^ 2 ≤ (ch x * ‖v‖) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) (le_mul_of_one_le_left (norm_nonneg _) h2) 2
    rw [dhy_sq]; nlinarith
  have h4 : ‖hy x‖ ≤ ch x := by
    refine abs_le_of_sq_le_sq' ?_ h0.le |>.2
    rw [norm_hy_sq]; linarith
  refine (norm_sub_le _ _).trans ?_
  rw [norm_smul, norm_smul, norm_inv, norm_div, norm_pow, Real.norm_of_nonneg h0.le, Real.norm_eq_abs]
  calc _ ≤ (ch x)⁻¹ * (2 * ch x * ‖v‖) + ch x * ‖v‖ / ch x ^ 2 * ch x := by gcongr
    _ = _ := by field_simp; norm_num

/-- For `c ≥ 2`: `c/(c² - 1)^{3/2} ≤ 4/c²`. -/
lemma kq_le {c : ℝ} (hc : 2 ≤ c) : c ^ 3 * kq c ≤ 1 + 4 / c ^ 2 ∧ 1 ≤ c ^ 3 * kq c := by
  have h0 : 0 < c ^ 2 - 1 := by nlinarith
  have hs := sqrt_pos.2 h0
  have e := sq_sqrt h0.le
  have hp : (0 : ℝ) < c := by linarith
  have hsc : √(c ^ 2 - 1) ≤ c := by rw [sqrt_le_left hp.le]; linarith
  have h1 : c ^ 3 * kq c = (c / √(c ^ 2 - 1)) ^ 3 := by rw [kq, div_pow, div_eq_mul_inv]
  have h2 : 1 ≤ c / √(c ^ 2 - 1) := (one_le_div hs).2 hsc
  refine ⟨?_, by rw [h1]; exact one_le_pow₀ h2⟩
  rw [h1]
  set r := c / √(c ^ 2 - 1) with hr
  have h3 : r ^ 2 * (c ^ 2 - 1) = c ^ 2 := by rw [hr, div_pow, e]; field_simp
  -- `r² = 1 + 1/(c² - 1)`, and `r³ ≤ r⁴`
  have h4 : r ^ 3 ≤ r ^ 4 := pow_le_pow_right₀ h2 (by norm_num)
  have h5 : r ^ 2 = c ^ 2 / (c ^ 2 - 1) := (eq_div_iff h0.ne').2 h3
  refine h4.trans ?_
  have h6 : r ^ 4 = (c ^ 2 / (c ^ 2 - 1)) ^ 2 := by rw [← h5]; ring
  rw [h6, div_pow, div_le_iff₀ (by positivity)]
  have h7 : (1 + 4 / c ^ 2) * (c ^ 2 - 1) ^ 2 - (c ^ 2) ^ 2 = (2 * c ^ 4 - 7 * c ^ 2 + 4) / c ^ 2 := by field_simp; ring
  have h8 : 0 ≤ (2 * c ^ 4 - 7 * c ^ 2 + 4) / c ^ 2 := div_nonneg (by nlinarith [sq_nonneg (c ^ 2 - 4)]) (by positivity)
  linarith

/-- **The kernel is a derivative up to a remainder of the order `1/c²`.** -/
lemma ker_sub_le (hc : 2 ≤ ch x) :
    ‖ker x v - (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x v)‖ ≤ 28 * ch (y * x) ^ 2 * ‖v‖ / ch x ^ 2 := by
  have h0 := ch_pos x
  have hC := ch_pos y⁻¹
  have h1 := one_le_ch (y * x)
  obtain ⟨q1, q2⟩ := kq_le hc
  have hk : kp (ch x) = ch x ^ 3 * kq (ch x) / ch x ^ 2 := by rw [kp]; field_simp
  have e : ker x v - (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x v) =
      kp (ch x) • cross (hy x - (ch x / ch y⁻¹) • hy y⁻¹) (dhy x v - (inner ℝ (gch x) v / ch y⁻¹) • hy y⁻¹) +
        ((ch x ^ 3 * kq (ch x) - 1) * (ch y⁻¹)⁻¹) • cross (hy y⁻¹) (dkl x v) := by
    rw [ker, cross_split (hy x) (dhy x v) (hy y⁻¹) (c := ch x) (C := ch y⁻¹) (m := inner ℝ (gch x) v) h0.ne', dkl, kp]
    module
  have hO : ‖hy y⁻¹‖ ≤ ch y⁻¹ := by
    refine abs_le_of_sq_le_sq' ?_ hC.le |>.2
    rw [norm_hy_sq]; linarith
  have b1 := (norm_cross_le (hy x - (ch x / ch y⁻¹) • hy y⁻¹) (dhy x v - (inner ℝ (gch x) v / ch y⁻¹) • hy y⁻¹)).trans
    (mul_le_mul (rel_le y x) (rel_dle y x v) (norm_nonneg _) (by positivity))
  have b2 := (norm_cross_le (hy y⁻¹) (dkl x v)).trans (mul_le_mul hO (dkl_le x v) (norm_nonneg _) hC.le)
  have h4 : 4 / ch x ^ 2 ≤ 1 := by rw [div_le_one (by positivity)]; nlinarith
  rw [e]
  refine (norm_add_le _ _).trans ?_
  rw [norm_smul, norm_smul, norm_mul, norm_inv, Real.norm_of_nonneg hC.le, Real.norm_of_nonneg (sub_nonneg.2 q2), hk,
    Real.norm_of_nonneg (by positivity)]
  calc _ ≤ 2 / ch x ^ 2 * (ch (y * x) * (2 * ch (y * x) * ‖v‖)) + 4 / ch x ^ 2 * (ch y⁻¹)⁻¹ * (ch y⁻¹ * (3 * ‖v‖)) := by
        gcongr <;> linarith
    _ = (4 * ch (y * x) ^ 2 + 12) * ‖v‖ / ch x ^ 2 := by field_simp; ring
    _ ≤ _ := by gcongr; nlinarith

end bounds

/-- **Decay of the Biot–Savart field.** -/
theorem BS_decay (h : CDiff 1 V) (hs : HasCompactSupport V) (hd : ∀ x, div V x = 0) : ∃ K, ∀ y, ‖BS V y‖ ≤ K / ch y ^ 2 := by
  obtain ⟨M, hM⟩ := hs.exists_bound_of_continuousOn continuous_ch.continuousOn
  obtain ⟨A, hA⟩ := hs.exists_bound_of_continuous h.continuous
  have hA0 : 0 ≤ A := (norm_nonneg _).trans (hA 1)
  set M' := max M 1 with hM'
  have hM1 : 1 ≤ M' := le_max_right _ _
  have hMx : ∀ x, V x ≠ 0 → ch x ≤ M' := fun x hx => (le_abs_self _).trans ((hM x (subset_tsupport V hx)).trans (le_max_left _ _))
  set K₁ := (1 / (4 * π)) * (28 * M' ^ 2 * A * (4 * M' ^ 2) * vol.real (tsupport V)) with hK₁
  have inv_ch : ∀ y : H3, ch y⁻¹ = ch y := fun y => by
    rw [ch_eq_cosh, ch_eq_cosh, ← dist_mul y y⁻¹, mul_inv_cancel, dist_comm]
  have far : ∀ y, 4 * M' ≤ ch y → ‖BS V y‖ ≤ K₁ / ch y ^ 2 := fun y hyc => by
    have hcy := ch_pos y
    have i1 := integrable_apply locallyIntegrable_kerL (h.hasFlow y).cont (hasCompactSupport_mul hs y)
    have e0 : ∫ x, dkl x (V (y * x)) ∂vol = 0 := by
      rw [← integral_dir h hs hd y hasFlow_kl]; simp only [sum_kl]
    have i2 : Integrable (fun x => dkl x (V (y * x))) vol := by
      refine Continuous.integrable_of_hasCompactSupport ?_ (supp_of (hasCompactSupport_mul hs y) fun x hx => by
        rw [hx]; simp [dkl, dhy])
      have c1 := (h.hasFlow y).cont
      have c2 := continuous_ch
      have hne : ∀ x : H3, ch x ≠ 0 := fun x => (ch_pos x).ne'
      exact ((c2.inv₀ hne).smul (continuous_dhy c1)).sub
        (((continuous_gch.inner c1).div (c2.pow 2) fun x => pow_ne_zero 2 (hne x)).smul continuous_hy)
    have i3 : Integrable (fun x => (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x (V (y * x)))) vol :=
      ((crossL (hy y⁻¹)).integrable_comp i2).smul (ch y⁻¹)⁻¹
    have e1 : ∫ x, (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x (V (y * x))) ∂vol = 0 := by
      rw [integral_smul, show ∫ x, cross (hy y⁻¹) (dkl x (V (y * x))) ∂vol = crossL (hy y⁻¹) (∫ x, dkl x (V (y * x)) ∂vol) from
        (crossL (hy y⁻¹)).integral_comp_comm i2, e0, map_zero, smul_zero]
    have e2 : BS V y = (1 / (4 * π)) • ∫ x, (kerL x (V (y * x)) - (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x (V (y * x)))) ∂vol := by
      rw [integral_sub i1 i3, e1, sub_zero, BS_eq]; rfl
    have b : ∀ x, ‖kerL x (V (y * x)) - (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x (V (y * x)))‖ ≤
        ((fun x => y * x) ⁻¹' tsupport V).indicator (fun _ => 28 * M' ^ 2 * A * (4 * M' ^ 2) / ch y ^ 2) x := fun x => by
      by_cases hx : V (y * x) = 0
      · rw [hx, map_zero, show dkl x 0 = 0 by simp [dkl, dhy], ← crossL_apply, map_zero, smul_zero, sub_zero, norm_zero]
        exact indicator_nonneg (fun _ _ => by positivity) _
      · rw [indicator_of_mem (show x ∈ (fun x => y * x) ⁻¹' tsupport V from subset_tsupport V hx), kerL_apply]
        have k1 := hMx _ hx
        have k2 := ch_inv_le y x
        have k0 := ch_pos x
        have k3 := one_le_ch (y * x)
        rw [inv_ch] at k2
        have k4 : ch y ≤ 2 * M' * ch x := k2.trans (by gcongr)
        have k5 : 2 ≤ ch x := by nlinarith [hyc]
        refine (ker_sub_le y x _ k5).trans ?_
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have k6 : ch y ^ 2 ≤ 4 * M' ^ 2 * ch x ^ 2 := by
          calc ch y ^ 2 ≤ (2 * M' * ch x) ^ 2 := by gcongr
            _ = _ := by ring
        calc _ ≤ 28 * M' ^ 2 * A * (4 * M' ^ 2 * ch x ^ 2) := by gcongr; exact hA _
          _ = _ := by ring
    have hms : MeasurableSet ((fun x => y * x) ⁻¹' tsupport V) :=
      ((isClosed_tsupport V).preimage (continuous_const.mul continuous_id)).measurableSet
    have hv : vol.real ((fun x => y * x) ⁻¹' tsupport V) = vol.real (tsupport V) := by
      rw [Measure.real, measure_preimage_mul, Measure.real]
    have hfin : vol ((fun x => y * x) ⁻¹' tsupport V) ≠ ⊤ := by rw [measure_preimage_mul]; exact hs.measure_lt_top.ne
    rw [e2, norm_smul, Real.norm_of_nonneg (by positivity)]
    refine (mul_le_mul_of_nonneg_left (norm_integral_le_of_norm_le ((integrable_indicator_iff hms).2 (integrableOn_const hfin))
      (Eventually.of_forall b)) (by positivity)).trans (le_of_eq ?_)
    rw [integral_indicator hms, setIntegral_const, hv, smul_eq_mul, hK₁]; ring
  obtain ⟨K₂, hK₂⟩ := (isCompact_ch_le (4 * M')).exists_bound_of_continuousOn (h.BS hs).continuous.continuousOn
  refine ⟨max K₁ (K₂ * (4 * M') ^ 2), fun y => ?_⟩
  have hcy := ch_pos y
  rcases le_total (4 * M') (ch y) with hy | hy
  · exact (far y hy).trans (by gcongr; exact le_max_left _ _)
  · rw [le_div_iff₀ (by positivity)]
    refine le_trans ?_ (le_max_right _ _)
    have := hK₂ y hy
    have h0 := (norm_nonneg _).trans this
    gcongr

/-- `1/cosh⁴ d` is integrable. -/
lemma integrable_ch : Integrable (fun x : H3 => (ch x ^ 4)⁻¹) vol := by
  have hc : Continuous fun x : H3 => (ch x ^ 4)⁻¹ := (continuous_ch.pow 4).inv₀ fun x => pow_ne_zero 4 (ch_pos x).ne'
  refine ⟨hc.aestronglyMeasurable, ?_⟩
  have hd : Measurable fun x : H3 => dist x 1 := (continuous_id.dist continuous_const).measurable
  have hm : Measurable fun r : ℝ => ENNReal.ofReal ((cosh r ^ 4)⁻¹) := by fun_prop
  have hj : Integrable (fun r : ℝ => 4 * π * (1 + r ^ 2)⁻¹) := integrable_inv_one_add_sq.const_mul _
  set I := ∫⁻ r : ℝ, ENNReal.ofReal (4 * π * (1 + r ^ 2)⁻¹) with hI
  have hIf : I < ⊤ := by
    have := hj.2
    rwa [HasFiniteIntegral, lintegral_congr fun r => (ofReal_norm (4 * π * (1 + r ^ 2)⁻¹)).symm,
      lintegral_congr fun r => by rw [Real.norm_of_nonneg (by positivity)]] at this
  have hb : ∀ n : ℕ, ∫⁻ x in Metric.ball (1 : H3) (n + 1), ‖(ch x ^ 4)⁻¹‖ₑ ∂vol ≤ I := fun n => by
    have hR : (0 : ℝ) < n + 1 := by positivity
    calc _ = ∫⁻ x in Metric.ball (1 : H3) (n + 1), ENNReal.ofReal ((cosh (dist x 1) ^ 4)⁻¹) ∂vol := by
          refine lintegral_congr fun x => ?_
          rw [← ofReal_norm, ch_eq_cosh, Real.norm_of_nonneg (by positivity)]
      _ = ∫⁻ r in Ioo 0 ((n : ℝ) + 1), ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r) * ENNReal.ofReal ((cosh r ^ 4)⁻¹) := by
          have e := lintegral_withDensity_eq_lintegral_mul (volume.restrict (Ioo 0 ((n : ℝ) + 1)))
            (f := fun r => ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r)) (by unfold DeTurckGluck.sphereArea; fun_prop) hm
          rw [← DeTurckGluck.map_dist_restrict_ball (g := .hyperbolic) (μ := vol) (x := (1 : H3)) hR
              (fun r h0 _ => vol_ball 1 h0), lintegral_map hm hd] at e
          exact e
      _ ≤ ∫⁻ r in Ioo 0 ((n : ℝ) + 1), ENNReal.ofReal (4 * π * (1 + r ^ 2)⁻¹) := by
          refine setLIntegral_mono (by fun_prop) fun r hr => ?_
          rw [← ENNReal.ofReal_mul (by unfold DeTurckGluck.sphereArea; positivity)]
          refine ENNReal.ofReal_le_ofReal ?_
          have h1 : r ≤ sinh r := self_le_sinh_iff.2 hr.1.le
          have h2 := cosh_sq r
          have h3 := cosh_pos r
          have h4 : 1 + r ^ 2 ≤ cosh r ^ 2 := by nlinarith [hr.1]
          rw [DeTurckGluck.sphereArea, mul_assoc]
          refine mul_le_mul_of_nonneg_left ?_ (by positivity)
          calc sinh r ^ 2 * (cosh r ^ 4)⁻¹ ≤ cosh r ^ 2 * (cosh r ^ 4)⁻¹ :=
                mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (hr.1.le.trans h1) (sinh_lt_cosh r).le 2) (by positivity)
            _ = (cosh r ^ 2)⁻¹ := by field_simp
            _ ≤ _ := by gcongr
      _ ≤ I := setLIntegral_le_lintegral _ _
  have hU : ⋃ n : ℕ, Metric.ball (1 : H3) (n + 1) = univ := by
    refine eq_univ_of_forall fun x => mem_iUnion.2 ?_
    obtain ⟨n, hn⟩ := exists_nat_gt (dist x 1)
    exact ⟨n, Metric.mem_ball.2 (by linarith)⟩
  have hmono : Monotone fun n : ℕ => Metric.ball (1 : H3) ((n : ℝ) + 1) := fun m n h =>
    Metric.ball_subset_ball (by have : (m : ℝ) ≤ n := by exact_mod_cast h
                                linarith)
  rw [HasFiniteIntegral, ← setLIntegral_univ, ← hU, setLIntegral_iUnion_of_directed _ hmono.directed_le]
  exact (iSup_le hb).trans_lt hIf

/-- **Finite energy.** -/
theorem memLp_BS (h : CDiff 1 V) (hs : HasCompactSupport V) (hd : ∀ x, div V x = 0) : MemLp (BS V) 2 vol := by
  obtain ⟨K, hK⟩ := BS_decay h hs hd
  have hc := (h.BS hs).continuous
  refine (memLp_two_iff_integrable_sq_norm hc.aestronglyMeasurable).2 ((integrable_ch.const_mul (K ^ 2)).mono'
    (hc.norm.pow 2).aestronglyMeasurable (Eventually.of_forall fun y => ?_))
  rw [norm_pow, norm_norm]
  calc ‖BS V y‖ ^ 2 ≤ (K / ch y ^ 2) ^ 2 := by gcongr; exact hK y
    _ = _ := by have := (ch_pos y).ne'; field_simp

end QOU.FluidDynamics.H3
