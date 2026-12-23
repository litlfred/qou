import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord

/-!
# The coordinates of the hyperboloid along the flows

`ch x = cosh d(x, 1)`, and `hy x` are the space coordinates of `x` on the hyperboloid, with `ch² = 1 + |hy|²`. The flows act linearly on
them.

Archimedean step: T2 derivatives along the flows

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

lemma cross_apply3 (u v : EuclideanSpace ℝ (Fin 3)) (i : Fin 3) : cross u v i = u (i + 1) * v (i + 2) - u (i + 2) * v (i + 1) := by
  rw [cross_eq]; fin_cases i <;> simp

lemma bas_apply (a i : Fin 3) : bas a i = if i = a then 1 else 0 := by simp [bas]

lemma inner3 (a b : EuclideanSpace ℝ (Fin 3)) : inner ℝ a b = a 0 * b 0 + a 1 * b 1 + a 2 * b 2 := by
  rw [PiLp.inner_apply, Fin.sum_univ_three]; simp; ring

namespace H3

/-- `cosh d(x, 1)`. -/
noncomputable def ch (x : H3) : ℝ := (x.z.re ^ 2 + x.z.im ^ 2 + x.t ^ 2 + 1) * x.t⁻¹ / 2

/-- The space coordinates on the hyperboloid. -/
noncomputable def hy (x : H3) : T3 := !₂[x.z.re * x.t⁻¹, x.z.im * x.t⁻¹, (x.z.re ^ 2 + x.z.im ^ 2 + x.t ^ 2 - 1) * x.t⁻¹ / 2]

lemma re_eq (x : H3) : x.z.re = x.t * hy x 0 := by
  have := x.pos.ne'; simp [hy]; field_simp

lemma im_eq (x : H3) : x.z.im = x.t * hy x 1 := by
  have := x.pos.ne'; simp [hy]; field_simp

/-- `t (c - Y₂) = 1`. -/
lemma t_mul (x : H3) : x.t * (ch x - hy x 2) = 1 := by
  have := x.pos.ne'; simp [hy, ch]; field_simp; ring

/-- `c² = 1 + |Y|²`. -/
lemma ch_sq (x : H3) : ch x ^ 2 = 1 + (hy x 0 ^ 2 + hy x 1 ^ 2 + hy x 2 ^ 2) := by
  have := x.pos.ne'; simp [hy, ch]; field_simp; ring

lemma ch_pos (x : H3) : 0 < ch x := by have := x.pos; unfold ch; positivity

lemma norm_hy_sq (x : H3) : ‖hy x‖ ^ 2 = ch x ^ 2 - 1 := by
  rw [ch_sq, EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp

lemma one_le_ch (x : H3) : 1 ≤ ch x := by
  have := ch_sq x; have := ch_pos x
  nlinarith [sq_nonneg (hy x 0), sq_nonneg (hy x 1), sq_nonneg (hy x 2)]

lemma ch_eq_cosh (x : H3) : ch x = cosh (dist x 1) := by
  have := x.pos.ne'
  rw [cosh_dist, one_z, one_t, sub_zero, Complex.sq_norm, Complex.normSq_apply, ch]; field_simp; ring

lemma norm_hy (x : H3) : ‖hy x‖ = sinh (dist x 1) := by
  refine (pow_left_inj₀ (norm_nonneg _) (sinh_nonneg_iff.2 dist_nonneg) two_ne_zero).1 ?_
  rw [norm_hy_sq, ch_eq_cosh, sinh_sq]

lemma one_lt_ch {x : H3} (h : x ≠ 1) : 1 < ch x := by
  rw [ch_eq_cosh, one_lt_cosh]; exact (dist_pos.2 h).ne'

lemma continuous_re' : Continuous fun x : H3 => x.z.re := Complex.continuous_re.comp continuous_z
lemma continuous_im' : Continuous fun x : H3 => x.z.im := Complex.continuous_im.comp continuous_z
lemma continuous_tinv : Continuous fun x : H3 => x.t⁻¹ := continuous_t.inv₀ fun x => x.pos.ne'

lemma continuous_ch : Continuous ch := by
  have h1 := continuous_re'; have h2 := continuous_im'; have h3 := continuous_t; have h4 := continuous_tinv
  unfold ch; fun_prop

lemma continuous_hy : Continuous hy := by
  have h1 := continuous_re'; have h2 := continuous_im'; have h3 := continuous_t; have h4 := continuous_tinv
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

lemma continuous_hy_apply (a : Fin 3) : Continuous fun x => hy x a := (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp continuous_hy

lemma flow_zero (a : Fin 3) (x : H3) : flow a 0 * x = x := by rw [flows.zero, one_mul]

/-- The derivatives of the three coordinates along the flows. -/
lemma hasDerivAt_flow (a : Fin 3) (x : H3) :
    HasDerivAt (fun s => (flow a s * x).z.re) (if a = 0 then 1 else if a = 2 then x.z.re else 0) 0 ∧
      HasDerivAt (fun s => (flow a s * x).z.im) (if a = 1 then 1 else if a = 2 then x.z.im else 0) 0 ∧
      HasDerivAt (fun s => (flow a s * x).t) (if a = 2 then x.t else 0) 0 := by
  have hid := hasDerivAt_id (0 : ℝ)
  have he := Real.hasDerivAt_exp 0
  rw [Real.exp_zero] at he
  fin_cases a <;> simp [mul_z, mul_t, flow]
  · exact ⟨by simpa using hid.add_const x.z.re, hasDerivAt_const _ _, hasDerivAt_const _ _⟩
  · exact ⟨hasDerivAt_const _ _, by simpa using hid.add_const x.z.im, hasDerivAt_const _ _⟩
  · exact ⟨by simpa using he.mul_const x.z.re, by simpa using he.mul_const x.z.im, by simpa using he.mul_const x.t⟩

/-- The derivatives of `hy`. -/
noncomputable def hy' (a : Fin 3) (x : H3) : T3 :=
  if a = 0 then !₂[ch x - hy x 2, 0, hy x 0] else if a = 1 then !₂[0, ch x - hy x 2, hy x 1] else !₂[0, 0, ch x]

lemma tinv_eq (x : H3) : x.t⁻¹ = ch x - hy x 2 := (eq_inv_of_mul_eq_one_right (t_mul x)).symm

lemma hasDerivAt_tinv (a : Fin 3) (x : H3) : HasDerivAt (fun s => (flow a s * x).t⁻¹) (if a = 2 then -x.t⁻¹ else 0) 0 := by
  have h := (hasDerivAt_flow a x).2.2.inv (by exact (flow a 0 * x).pos.ne')
  refine h.congr_deriv ?_
  have := x.pos.ne'
  rw [flow_zero]
  split_ifs
  · field_simp
  · simp

lemma hasDerivAt_ch (a : Fin 3) (x : H3) : HasDerivAt (fun s => ch (flow a s * x)) (hy x a) 0 := by
  obtain ⟨h0, h1, h2⟩ := hasDerivAt_flow a x
  have h3 := hasDerivAt_tinv a x
  refine (((((h0.pow 2).add (h1.pow 2)).add (h2.pow 2)).add_const 1 |>.mul h3).div_const 2).congr_deriv ?_
  have := x.pos.ne'
  simp only [flow_zero, Pi.pow_apply, Pi.add_apply]
  fin_cases a <;> simp [hy] <;> field_simp <;> ring

lemma hasDerivAt_hy (a : Fin 3) (x : H3) : HasDerivAt (fun s => hy (flow a s * x)) (hy' a x) 0 := by
  obtain ⟨h0, h1, h2⟩ := hasDerivAt_flow a x
  have h3 := hasDerivAt_tinv a x
  have := x.pos.ne'
  have k0 := h0.mul h3
  have k1 := h1.mul h3
  have k2 := (((((h0.pow 2).add (h1.pow 2)).add (h2.pow 2)).sub_const 1).mul h3).div_const 2
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine k0.congr_deriv ?_
    simp only [flow_zero]
    fin_cases a <;> simp [hy', hy, ch] <;> field_simp <;> ring
  · refine k1.congr_deriv ?_
    simp only [flow_zero]
    fin_cases a <;> simp [hy', hy, ch] <;> field_simp <;> ring
  · refine k2.congr_deriv ?_
    simp only [flow_zero, Pi.pow_apply, Pi.add_apply]
    fin_cases a <;> simp [hy', hy, ch] <;> field_simp <;> ring

lemma continuous_hy' (a : Fin 3) : Continuous (hy' a) := by
  have h1 := continuous_ch; have h2 := continuous_hy_apply 0; have h3 := continuous_hy_apply 1; have h4 := continuous_hy_apply 2
  have h : hy' a = fun x => !₂[hy' a x 0, hy' a x 1, hy' a x 2] := funext fun x => by ext i; fin_cases i <;> rfl
  rw [h]
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases a <;> fin_cases i <;> simp [hy'] <;> fun_prop

end H3

end QOU.FluidDynamics
