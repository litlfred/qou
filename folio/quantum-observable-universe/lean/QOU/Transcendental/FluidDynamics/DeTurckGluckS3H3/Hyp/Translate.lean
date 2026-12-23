import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv

/-!
# The Biot–Savart integral in hyperbolic space as a convolution

Archimedean step: T2 the kernel on the group

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma dist_mul (y x : H3) : dist (y * x) y = dist x 1 := by
  refine (cosh_inj_of_nonneg dist_nonneg dist_nonneg).1 ?_
  have hy := y.pos.ne'
  have hx := x.pos.ne'
  rw [cosh_dist, cosh_dist, mul_z, mul_t, one_z, one_t, add_sub_cancel_left, sub_zero, norm_mul, Complex.norm_real, mul_pow,
    Real.norm_eq_abs, sq_abs]
  field_simp where
  cosh_inj_of_nonneg {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : cosh a = cosh b ↔ a = b :=
    ⟨fun h => le_antisymm (le_of_cosh_le ha hb h.le) (le_of_cosh_le hb ha h.ge), fun h => by rw [h]⟩

/-- The axis of the half-turn, up to a factor. -/
noncomputable def ax (x : H3) : T3 := !₂[-(x.t * hy x 0), -(x.t * hy x 1), 1 + x.t]

lemma axis_mul (y x : H3) : axis (y * x) y = y.t • ax x := by
  have r0 := re_eq x
  have r1 := im_eq x
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [axis, ax, pos', mul_z, mul_t, e, r0, r1]
  ring

lemma ax_sq (x : H3) : inner ℝ (ax x) (ax x) = 2 * x.t * (ch x + 1) := by
  have h2 := t_mul x
  have h3 := ch_sq x
  rw [inner3]
  simp [ax]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  grind

lemma gradCosh_mul (y x : H3) : gradCosh (y * x) y = -hy x := by
  have hy := y.pos.ne'
  have hx := x.pos.ne'
  have h2 := tinv_eq x
  have e : ‖axis (y * x) y‖ ^ 2 = y.t ^ 2 * (2 * x.t * (ch x + 1)) := by
    rw [axis_mul, norm_smul, mul_pow, ← real_inner_self_eq_norm_sq (ax x), ax_sq, Real.norm_eq_abs, sq_abs]
  have h4 : (y.t * x.t)⁻¹ * y.t = x.t⁻¹ := by field_simp
  have h5 : y.t ^ 2 * (2 * x.t * (ch x + 1)) / (2 * y.t) = y.t * (x.t * (ch x + 1)) := by field_simp
  rw [gradCosh, e, axis_mul, mul_t, h5, mul_smul, ← smul_sub, smul_smul, h4]
  have h6 : x.t⁻¹ * x.t = 1 := inv_mul_cancel₀ hx
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [ax, H3.e]
  · rw [← mul_assoc, h6, one_mul]
  · rw [← mul_assoc, h6, one_mul]
  · linear_combination (-ch x) * h6 + h2

lemma transport_mul (y x : H3) (v : T3) :
    H3.transport y (y * x) v = (inner ℝ (ax x) (flip v) / (x.t * (ch x + 1))) • ax x - flip v := by
  have hy := y.pos.ne'
  have hx := x.pos.ne'
  have hc := (add_pos (ch_pos x) one_pos).ne'
  rw [transport_apply, axis_mul, norm_smul, mul_pow, ← real_inner_self_eq_norm_sq (ax x), ax_sq, Real.norm_eq_abs, sq_abs,
    real_inner_smul_left, smul_smul]
  congr 2
  field_simp

lemma deriv_kernel {α : ℝ} (h0 : 0 < α) : deriv (DeTurckGluck.kernel .hyperbolic) α = 1 / (4 * π) * kp (cosh α) * sinh α := by
  have hs := (sinh_pos_iff.2 h0).ne'
  have h : HasDerivAt (fun α => -(1 / (4 * π)) / sinh α) _ α := ((hasDerivAt_const α (-(1 / (4 * π)))).div (hasDerivAt_sinh α) hs)
  change deriv (fun α => -(1 / (4 * π)) / sinh α) α = _
  have := pi_ne_zero
  rw [h.deriv, kp, kq_cosh h0]
  field_simp
  simp

/-- **The kernel of the Biot–Savart integral.** -/
lemma kernel_eq (y : H3) {x : H3} (hx : x ≠ 1) (v : T3) :
    cross (H3.transport y (y * x) v) (deriv (DeTurckGluck.kernel .hyperbolic) (dist (y * x) y) • gradDist (y * x) y) =
      (1 / (4 * π)) • ker x v := by
  have hs := (sinh_pos_iff.2 (dist_pos.2 hx)).ne'
  have h1 : deriv (DeTurckGluck.kernel .hyperbolic) (dist (y * x) y) • gradDist (y * x) y = -((1 / (4 * π) * kp (ch x)) • hy x) := by
    rw [gradDist, gradCosh_mul, norm_neg, norm_hy, dist_mul, deriv_kernel (dist_pos.2 hx), ← ch_eq_cosh, smul_neg, smul_neg, smul_smul,
      mul_assoc, mul_inv_cancel₀ hs, mul_one]
  have h2 := t_mul x
  have h3 := ch_sq x
  have hc := (add_pos (ch_pos x) one_pos).ne'
  have ht := x.pos.ne'
  have key : cross (hy x) ((inner ℝ (ax x) (flip v) / (x.t * (ch x + 1))) • ax x - flip v) = cross (hy x) (dhy x v) := by
    have hq : inner ℝ (ax x) (flip v) / (x.t * (ch x + 1)) * (x.t * (ch x + 1)) = inner ℝ (ax x) (flip v) :=
      div_mul_cancel₀ _ (mul_ne_zero ht hc)
    generalize inner ℝ (ax x) (flip v) / (x.t * (ch x + 1)) = r at *
    simp only [inner3, ax, flip, H3.e, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul] at hq
    refine PiLp.ext fun i => ?_
    simp only [inner3, ax, flip, H3.e, dhy, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
    simp at hq
    fin_cases i <;> simp <;> generalize ch x = c at * <;> generalize hy x = Y at * <;> generalize x.t = t at * <;> grind
  rw [h1, transport_mul, ker, ← key]
  refine PiLp.ext fun i => ?_
  simp only [PiLp.neg_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

/-- **The Biot–Savart integral is a convolution.** -/
theorem BS_eq (V : H3 → T3) : BS V = fun y => (1 / (4 * π)) • conv kerL V y := funext fun y => by
  change ∫ x in univ, cross (H3.transport y x (V x)) (deriv (DeTurckGluck.kernel .hyperbolic) (dist x y) • gradDist x y) ∂vol = _
  rw [setIntegral_univ, ← integral_mul_left_eq_self _ y, conv, ← integral_smul]
  refine integral_congr_ae ((ae_ne 1).mono fun x hx => ?_)
  beta_reduce
  rw [kerL_apply]
  exact kernel_eq y hx _

/-- `coth` as a function of `cosh`. -/
noncomputable def kf (c : ℝ) : ℝ := c * ((c ^ 2 - 1) * kq c)

lemma kf_eq {x : H3} (hx : x ≠ 1) : kf (ch x) = cosh (dist x 1) / sinh (dist x 1) := by
  have hs := (sinh_pos_iff.2 (dist_pos.2 hx)).ne'
  rw [kf, ← norm_hy_sq, norm_hy, ch_eq_cosh, kq_cosh (dist_pos.2 hx)]; field_simp

lemma hasDerivAt_kf {c : ℝ} (hc : 1 < c) : HasDerivAt kf (-kq c) c := by
  have h0 : c ^ 2 - 1 ≠ 0 := by nlinarith
  refine ((hasDerivAt_id c).mul ((((hasDerivAt_id c).pow 2).sub_const 1).mul (hasDerivAt_kq hc))).congr_deriv ?_
  simp only [id, kq', Pi.mul_apply, Pi.pow_apply]
  field_simp
  push_cast
  ring

/-- The potential. -/
lemma pot_eq (V : H3 → T3) (y : H3) : pot V y = -(1 / (4 * π)) * ∫ x, kf (ch x) * div V (y * x) ∂vol := by
  rw [pot, ← integral_mul_left_eq_self _ y, ← integral_const_mul]
  refine integral_congr_ae ((ae_ne 1).mono fun x hx => ?_)
  beta_reduce
  rw [dist_mul, kf_eq hx]
  ring

end QOU.FluidDynamics.H3
