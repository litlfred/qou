import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm
import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation

/-!
# The kernels of the linking integrals as integrals over a segment

`coneK A B` is the integral of `ρ(1-ρ) / |ρ A - (1-ρ) B|⁴` over `[0, 1]`.
* It is homogeneous of degree `-2` in each vector (`coneK_smul`).
* For unit vectors at the angle `α` it is `(sin α + (π - α) cos α) / (2 sin³ α)` (`integral_quad_sq`), and the integral of
  `1 / |ρ A - (1-ρ) B|²` is `(π - α) / sin α` (`integral_quad`).
* `integral_flat` is the integral that gives Gauss's kernel `1/r³`.

Archimedean step: T2 the kernels of the linking integrals

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology

namespace QOU.FluidDynamics.S3

/-- The integral of `ρ(1-ρ) / |ρ A - (1-ρ) B|⁴`. -/
noncomputable def coneK (A B : E4) : ℝ :=
  ∫ ρ in (0 : ℝ)..1, ρ * (1 - ρ) / dot4 (ρ • A - (1 - ρ) • B) (ρ • A - (1 - ρ) • B) ^ 2

lemma dot4_smul (c : ℝ) (z : E4) : dot4 (c • z) (c • z) = c ^ 2 * dot4 z z := by simp [dot4]; ring

/-- `coneK` is homogeneous of degree `-2` in each vector. -/
lemma coneK_smul {l m : ℝ} (hl : 0 < l) (hm : 0 < m) {A B : E4} (h0 : ∀ ρ ∈ Icc (0 : ℝ) 1, ρ • A - (1 - ρ) • B ≠ 0) :
    l ^ 2 * m ^ 2 * coneK (l • A) (m • B) = coneK A B := by
  let d : ℝ → ℝ := fun ρ => l * ρ + m * (1 - ρ)
  let u : ℝ → ℝ := fun ρ => l * ρ / d ρ
  have hd : ∀ ρ ∈ Icc (0 : ℝ) 1, 0 < d ρ := fun ρ hρ => by
    rcases hρ.1.eq_or_lt with h | h
    · simp only [d, ← h]; linarith
    · have := mul_pos hl h
      have := mul_nonneg hm.le (sub_nonneg.2 hρ.2)
      simp only [d]; linarith
  have hu : ∀ ρ ∈ Icc (0 : ℝ) 1, u ρ ∈ Icc (0 : ℝ) 1 := fun ρ hρ => by
    refine ⟨div_nonneg (mul_nonneg hl.le hρ.1) (hd ρ hρ).le, (div_le_one (hd ρ hρ)).2 ?_⟩
    have := mul_nonneg hm.le (sub_nonneg.2 hρ.2)
    simp only [d]; linarith
  have h1 : ∀ ρ ∈ uIcc (0 : ℝ) 1, HasDerivAt u (l * m / d ρ ^ 2) ρ := fun ρ hρ => by
    rw [uIcc_of_le zero_le_one] at hρ
    have e1 : HasDerivAt d (l - m) ρ := by
      refine (((hasDerivAt_id ρ).const_mul l).add (((hasDerivAt_id ρ).const_sub 1).const_mul m)).congr_deriv ?_
      ring
    refine (((hasDerivAt_id ρ).const_mul l).div e1 (hd ρ hρ).ne').congr_deriv ?_
    simp only [d, id]
    ring
  have hc : ContinuousOn d (uIcc 0 1) := by fun_prop
  have h2 := intervalIntegral.integral_comp_mul_deriv'' (f := u) (f' := fun ρ => l * m / d ρ ^ 2)
    (g := fun ρ => ρ * (1 - ρ) / dot4 (ρ • A - (1 - ρ) • B) (ρ • A - (1 - ρ) • B) ^ 2) (a := 0) (b := 1)
    (fun ρ hρ => (h1 ρ hρ).continuousAt.continuousWithinAt)
    (fun ρ hρ => (h1 ρ (Ioo_subset_Icc_self hρ)).hasDerivWithinAt)
    (continuousOn_const.div (hc.pow 2) fun ρ hρ => pow_ne_zero 2 (hd ρ (by rwa [uIcc_of_le zero_le_one] at hρ)).ne') ?_
  · have e0 : u 0 = 0 := by simp [u]
    have e1 : u 1 = 1 := by simp [u, d, hl.ne']
    rw [e0, e1] at h2
    rw [coneK, coneK, ← h2, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun ρ hρ => ?_
    rw [uIcc_of_le zero_le_one] at hρ
    have hdρ := (hd ρ hρ).ne'
    have e : ρ • l • A - (1 - ρ) • m • B = d ρ • (u ρ • A - (1 - u ρ) • B) := by
      have e2 : d ρ * u ρ = l * ρ := mul_div_cancel₀ _ hdρ
      have e3 : d ρ * (1 - u ρ) = m * (1 - ρ) := by rw [mul_sub, e2]; simp only [d]; ring
      rw [smul_sub, smul_smul, smul_smul, smul_smul, smul_smul, e2, e3, mul_comm l, mul_comm m]
    have hn := dot4_self_ne (h0 (u ρ) (hu ρ hρ))
    have e4 : u ρ * (1 - u ρ) = l * ρ * (m * (1 - ρ)) / d ρ ^ 2 := by
      have : 1 - u ρ = m * (1 - ρ) / d ρ := by
        rw [eq_div_iff hdρ, sub_mul, div_mul_cancel₀ _ hdρ]; simp only [d]; ring
      rw [this]; change l * ρ / d ρ * _ = _; rw [div_mul_div_comm, sq]
    simp only [Function.comp]
    rw [e, dot4_smul, e4]
    field_simp
  · refine ContinuousOn.div (by fun_prop) (ContinuousOn.pow ?_ 2) ?_
    · unfold dot4; fun_prop
    · rintro _ ⟨ρ, hρ, rfl⟩
      rw [uIcc_of_le zero_le_one] at hρ
      exact pow_ne_zero 2 (dot4_self_ne (h0 _ (hu ρ hρ)))

section Angle

variable {c s : ℝ} (hs : 0 < s) (hcs : c ^ 2 + s ^ 2 = 1)

include hs hcs

omit hs in
lemma quad_eq (ρ : ℝ) : ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c = (ρ - (1 - ρ) * c) ^ 2 + ((1 - ρ) * s) ^ 2 := by
  linear_combination -(1 - ρ) ^ 2 * hcs

lemma quad_pos (ρ : ℝ) : 0 < ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c := by
  rw [quad_eq hcs]
  rcases eq_or_ne ρ 1 with h | h
  · rw [h]; norm_num
  · have : 0 < ((1 - ρ) * s) ^ 2 := sq_pos_of_ne_zero (mul_ne_zero (sub_ne_zero.2 h.symm) hs.ne')
    positivity

lemma hasDerivAt_angle {ρ : ℝ} (hρ : ρ < 1) : HasDerivAt (fun ρ => arctan ((ρ - (1 - ρ) * c) / ((1 - ρ) * s)))
    (s / (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c)) ρ := by
  have h1 : (1 - ρ) ≠ 0 := (sub_pos.2 hρ).ne'
  have h2 := (hasDerivAt_id ρ).const_sub 1
  have h3 := ((hasDerivAt_id ρ).sub (h2.mul_const c)).div (h2.mul_const s) (mul_ne_zero h1 hs.ne')
  refine h3.arctan.congr_deriv ?_
  have h4 := (quad_pos hs hcs ρ).ne'
  rw [quad_eq hcs] at h4 ⊢
  have h5 : 1 + ((ρ - (1 - ρ) * c) / ((1 - ρ) * s)) ^ 2 = ((ρ - (1 - ρ) * c) ^ 2 + ((1 - ρ) * s) ^ 2) / ((1 - ρ) * s) ^ 2 := by
    rw [div_pow, add_comm, add_div, div_self (pow_ne_zero 2 (mul_ne_zero h1 hs.ne'))]
  simp only [id, Pi.sub_apply, Pi.div_apply]
  rw [h5]
  field_simp
  ring

omit hcs in
lemma tendsto_angle : Tendsto (fun ρ => arctan ((ρ - (1 - ρ) * c) / ((1 - ρ) * s))) (𝓝[<] 1) (𝓝 (π / 2)) := by
  refine (tendsto_nhds_of_tendsto_nhdsWithin tendsto_arctan_atTop).comp ?_
  have h1 : Tendsto (fun ρ : ℝ => ρ - (1 - ρ) * c) (𝓝[<] 1) (𝓝 1) := by
    have : ContinuousAt (fun ρ : ℝ => ρ - (1 - ρ) * c) 1 := by fun_prop
    simpa using this.tendsto.mono_left nhdsWithin_le_nhds
  have h2 : Tendsto (fun ρ : ℝ => (1 - ρ) * s) (𝓝[<] 1) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt (fun ρ : ℝ => (1 - ρ) * s) 1 := by fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with ρ hρ using mul_pos (sub_pos.2 hρ) hs
  simpa only [div_eq_mul_inv] using h1.pos_mul_atTop one_pos h2.inv_tendsto_nhdsGT_zero

end Angle

lemma arctan_start {α : ℝ} (h0 : 0 < α) (h1 : α < π) : arctan ((0 - (1 - 0) * cos α) / ((1 - 0) * sin α)) = α - π / 2 := by
  have e : (0 - (1 - 0) * cos α) / ((1 - 0) * sin α) = tan (α - π / 2) := by
    rw [tan_eq_sin_div_cos, sin_sub_pi_div_two, cos_sub_pi_div_two, sub_zero, one_mul, one_mul, zero_sub]
  rw [e, arctan_tan (by linarith) (by linarith)]

/-- The integral of `1 / |ρ A - (1-ρ) B|²` for unit vectors at the angle `α`. -/
lemma integral_quad {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    ∫ ρ in (0 : ℝ)..1, (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α)⁻¹ = (π - α) * (sin α)⁻¹ := by
  have hs := sin_pos_of_pos_of_lt_pi h0 h1
  have hcs := cos_sq_add_sin_sq α
  have hd := fun ρ (hρ : ρ < 1) => hasDerivAt_angle hs hcs hρ
  have hq := fun ρ => (quad_pos hs hcs ρ).ne'
  have h2 := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto (zero_lt_one' ℝ) (fun ρ hρ => hd ρ hρ.2)
    (ContinuousOn.intervalIntegrable (continuousOn_const.div (by fun_prop) fun ρ _ => hq ρ))
    ((hd 0 zero_lt_one).continuousAt.tendsto.mono_left nhdsWithin_le_nhds) (tendsto_angle hs)
  rw [arctan_start h0 h1] at h2
  simp only [div_eq_mul_inv, intervalIntegral.integral_const_mul] at h2
  rw [eq_mul_inv_iff_mul_eq₀ hs.ne', mul_comm, h2]
  ring

/-- The integral of `ρ(1-ρ) / |ρ A - (1-ρ) B|⁴` for unit vectors at the angle `α`. -/
lemma integral_quad_sq {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    ∫ ρ in (0 : ℝ)..1, ρ * (1 - ρ) / (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α) ^ 2 =
      (sin α + (π - α) * cos α) / (2 * sin α ^ 3) := by
  have hs := sin_pos_of_pos_of_lt_pi h0 h1
  have hcs := cos_sq_add_sin_sq α
  have hq := fun ρ => (quad_pos hs hcs ρ).ne'
  have hr : ∀ ρ : ℝ, HasDerivAt (fun ρ => (ρ * cos α - (1 - ρ)) * (1 - ρ) / (2 * sin α ^ 2 *
      (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α))) (ρ * (1 - ρ) / (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α) ^ 2 -
        cos α / (2 * sin α ^ 3) * (sin α / (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α))) ρ := fun ρ => by
    have i := hasDerivAt_id ρ
    have j := i.const_sub 1
    have k := ((i.mul_const (cos α)).sub j).mul j
    have q := (((i.pow 2).add (j.pow 2)).sub (((i.const_mul 2).mul j).mul_const (cos α))).const_mul (2 * sin α ^ 2)
    refine (k.div q (mul_ne_zero (by positivity) (hq ρ))).congr_deriv ?_
    have := hq ρ
    simp only [id, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.pow_apply]
    field_simp
    have e : cos α ^ 2 = 1 - sin α ^ 2 := by linarith
    ring_nf
    simp only [e]
    ring
  have hd := fun ρ (hρ : ρ < 1) => (hr ρ).add ((hasDerivAt_angle hs hcs hρ).const_mul (cos α / (2 * sin α ^ 3)))
  simp only [sub_add_cancel] at hd
  have h2 := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto (zero_lt_one' ℝ) (fun ρ hρ => hd ρ hρ.2)
    (ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by fun_prop) fun ρ _ => pow_ne_zero 2 (hq ρ)))
    ((hd 0 zero_lt_one).continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
    (((hr 1).continuousAt.tendsto.mono_left nhdsWithin_le_nhds).add ((tendsto_angle hs).const_mul _))
  rw [h2]
  simp only [Pi.add_apply]
  rw [arctan_start h0 h1]
  field_simp
  ring

/-- The integral that gives Gauss's kernel. -/
lemma integral_flat {w : ℝ} (hw : 0 < w) :
    ∫ ρ in (0 : ℝ)..1, (2 * ρ * (1 - ρ)) ^ 2 * (1 + (2 * ρ - 1) ^ 2) / ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2) ^ 2 =
      π / (2 * w ^ 3) := by
  have hq : ∀ ρ : ℝ, (2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2 ≠ 0 := fun ρ h => by
    have h1 : 2 * ρ - 1 = 0 := by nlinarith [sq_nonneg (2 * ρ * (1 - ρ) * w), sq_nonneg (2 * ρ - 1)]
    have h2 : ρ = 1 / 2 := by linarith
    rw [h2] at h; norm_num at h; exact hw.ne' h
  have hr : ∀ ρ : ℝ, HasDerivAt (fun ρ => (2 * ρ - 1) * (2 * ρ * (1 - ρ)) / (2 * w ^ 2 *
      ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2))) ((2 * ρ * (1 - ρ)) ^ 2 * (1 + (2 * ρ - 1) ^ 2) /
        ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2) ^ 2 -
      1 / (2 * w ^ 3) * (w * (1 + (2 * ρ - 1) ^ 2) / ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2))) ρ := fun ρ => by
    have i := hasDerivAt_id ρ
    have j := i.const_sub 1
    have m := (i.const_mul 2).mul j
    have k := (i.const_mul 2).sub_const 1
    refine ((k.mul m).div ((((m.pow 2).mul_const (w ^ 2)).add (k.pow 2)).const_mul (2 * w ^ 2))
      (mul_ne_zero (by positivity) (hq ρ))).congr_deriv ?_
    have := hq ρ
    simp only [id, Pi.add_apply, Pi.mul_apply, Pi.pow_apply]
    field_simp
    ring
  have ha : ∀ ρ ∈ Ioo (0 : ℝ) 1, HasDerivAt (fun ρ => arctan ((2 * ρ - 1) / (2 * ρ * (1 - ρ) * w)))
      (w * (1 + (2 * ρ - 1) ^ 2) / ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2)) ρ := fun ρ hρ => by
    have i := hasDerivAt_id ρ
    have j := i.const_sub 1
    have m := ((i.const_mul 2).mul j).mul_const w
    have k := (i.const_mul 2).sub_const 1
    have hρ₀ := hρ.1.ne'
    have hρ₁ := (sub_pos.2 hρ.2).ne'
    have h1 : 2 * ρ * (1 - ρ) * w ≠ 0 := (mul_pos (mul_pos (mul_pos two_pos hρ.1) (sub_pos.2 hρ.2)) hw).ne'
    refine (k.div m h1).arctan.congr_deriv ?_
    have := hq ρ
    have h5 : 1 + ((2 * ρ - 1) / (2 * ρ * (1 - ρ) * w)) ^ 2 =
        ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2) / (2 * ρ * (1 - ρ) * w) ^ 2 := by
      rw [div_pow, eq_div_iff (pow_ne_zero 2 h1), add_mul, div_mul_cancel₀ _ (pow_ne_zero 2 h1)]; ring
    simp only [id, Pi.mul_apply, Pi.div_apply]
    rw [h5]
    field_simp
    ring
  have m0 : ∀ e : ℝ, e = 0 ∨ e = 1 → ∀ F : Filter ℝ, F ≤ 𝓝 e → (∀ᶠ ρ in F, ρ ∈ Ioo (0 : ℝ) 1) →
      Tendsto (fun ρ : ℝ => 2 * ρ * (1 - ρ) * w) F (𝓝[>] 0) := fun e he F hF hI => by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt (fun ρ : ℝ => 2 * ρ * (1 - ρ) * w) e := by fun_prop
      have h2 := this.tendsto.mono_left hF
      rcases he with rfl | rfl <;> simpa using h2
    · filter_upwards [hI] with ρ hρ using mul_pos (mul_pos (mul_pos two_pos hρ.1) (sub_pos.2 hρ.2)) hw
  have t1 : Tendsto (fun ρ => arctan ((2 * ρ - 1) / (2 * ρ * (1 - ρ) * w))) (𝓝[<] 1) (𝓝 (π / 2)) := by
    refine (tendsto_nhds_of_tendsto_nhdsWithin tendsto_arctan_atTop).comp ?_
    have h1 : Tendsto (fun ρ : ℝ => 2 * ρ - 1) (𝓝[<] 1) (𝓝 1) := by
      have : ContinuousAt (fun ρ : ℝ => 2 * ρ - 1) 1 := by fun_prop
      have h2 := this.tendsto.mono_left (nhdsWithin_le_nhds (s := Iio 1))
      norm_num at h2; exact h2
    simpa only [div_eq_mul_inv] using h1.pos_mul_atTop one_pos
      (m0 1 (Or.inr rfl) _ nhdsWithin_le_nhds (Ioo_mem_nhdsLT zero_lt_one)).inv_tendsto_nhdsGT_zero
  have t0 : Tendsto (fun ρ => arctan ((2 * ρ - 1) / (2 * ρ * (1 - ρ) * w))) (𝓝[>] 0) (𝓝 (-(π / 2))) := by
    refine (tendsto_nhds_of_tendsto_nhdsWithin tendsto_arctan_atBot).comp ?_
    have h1 : Tendsto (fun ρ : ℝ => 2 * ρ - 1) (𝓝[>] 0) (𝓝 (-1)) := by
      have : ContinuousAt (fun ρ : ℝ => 2 * ρ - 1) 0 := by fun_prop
      have h2 := this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      norm_num at h2; exact h2
    simpa only [div_eq_mul_inv] using h1.neg_mul_atTop (by norm_num)
      (m0 0 (Or.inl rfl) _ nhdsWithin_le_nhds (Ioo_mem_nhdsGT zero_lt_one)).inv_tendsto_nhdsGT_zero
  have hd := fun ρ (hρ : ρ ∈ Ioo (0 : ℝ) 1) => (hr ρ).add ((ha ρ hρ).const_mul (1 / (2 * w ^ 3)))
  simp only [sub_add_cancel] at hd
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto (zero_lt_one' ℝ) hd
    (ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by fun_prop) fun ρ _ => pow_ne_zero 2 (hq ρ)))
    (((hr 0).continuousAt.tendsto.mono_left nhdsWithin_le_nhds).add (t0.const_mul _))
    (((hr 1).continuousAt.tendsto.mono_left nhdsWithin_le_nhds).add (t1.const_mul _))]
  field_simp
  ring

end QOU.FluidDynamics.S3
