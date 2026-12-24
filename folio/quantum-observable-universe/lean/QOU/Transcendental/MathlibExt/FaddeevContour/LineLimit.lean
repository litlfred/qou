/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.PoleResidue
import QOU.Transcendental.MathlibExt.QRatioBound
import QOU.Transcendental.MathlibExt.QHypSeries

/-!
# The integral over far left lines tends to `0`, for `|b| = 1`

For `|b| = 1` one has `b − b⁻¹ = 2i Im b`, so the line `Re w = x` is invariant under `w ↦ w + (b − b⁻¹)`, which
multiplies `e^{2πi b w}` by `q = e^{2πi b²}`. So the values of `e^{2πi b w}` on the line are `qᵏ` times a compact
set, and the product of the `N` step factors is bounded by `C · max(1, Π|a_i/b_i|)^N` on the whole line.

Archimedean step: T3 `tendsto_lineIntegral`
-/

set_option autoImplicit false

open Set Filter Topology MeasureTheory

namespace Complex.Faddeev

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] {b z w : ℂ} {A B : ι → ℂ} {x : ℝ}

theorem norm_expMul_self_lt_one (hr : 0 < b.re) (hi : 0 < b.im) : ‖expMul b b‖ < 1 := by
  have : expMul b b = exp (2 * Real.pi * I * (b * b)) := by unfold expMul; congr 1; ring
  rw [this, norm_exp_two_pi_I_mul, Real.exp_lt_one_iff, mul_im]
  have := Real.pi_pos
  have : 0 < Real.pi * (b.re * b.im) := by positivity
  linarith

theorem norm_expMul_inv_self (hr : 0 < b.re) (hi : 0 < b.im) : ‖(expMul b⁻¹ b⁻¹)⁻¹‖ < 1 := by
  have : (expMul b⁻¹ b⁻¹)⁻¹ = exp (2 * Real.pi * I * (-(b⁻¹ * b⁻¹))) := by
    unfold expMul; rw [← exp_neg]; congr 1; ring
  rw [this, norm_exp_two_pi_I_mul, Real.exp_lt_one_iff, neg_im, mul_im, inv_re, inv_im]
  have := Real.pi_pos
  have := normSq_pos.2 (ne_zero_of_re_pos hr)
  have : 0 < Real.pi * (b.re / normSq b * (b.im / normSq b)) := by positivity
  have e : b.re / normSq b * (-b.im / normSq b) = -(b.re / normSq b * (b.im / normSq b)) := by ring
  have e' : -b.im / normSq b * (b.re / normSq b) = -(b.re / normSq b * (b.im / normSq b)) := by ring
  rw [e, e']
  linarith

/-- The line `Re w = x` misses the grid `-B_i + ℤ Re b`. -/
def OffGrid (b : ℂ) (B : ι → ℂ) (x : ℝ) : Prop := ∀ i, ∀ k : ℤ, x + (B i).re + k * b.re ≠ 0

theorem inv_re_of_norm (h : ‖b‖ = 1) : b⁻¹.re = b.re ∧ b⁻¹.im = -b.im := by
  have : normSq b = 1 := by rw [normSq_eq_norm_sq, h]; norm_num
  rw [inv_re, inv_im, this]; simp

omit [Fintype ι] in
theorem OffGrid.not_left (h1 : ‖b‖ = 1) (h : OffGrid b B x) (hw : ∃ k : ℤ, w.re = x + k * b.re) : w ∉ leftPoles b B := by
  rintro ⟨j, m, n, e⟩
  obtain ⟨k, hk⟩ := hw
  refine h j (k + m + n) ?_
  have := congrArg re e
  rw [add_re, neg_re, re_cone, (inv_re_of_norm h1).1, hk] at this
  push_cast; linarith

omit [Fintype ι] in
theorem OffGrid.ne_one (h1 : ‖b‖ = 1) (h : OffGrid b B x) (i : ι) (hw : w.re = x) (l : ℤ) :
    expMul b (B i) * expMul b w * expMul b b ^ l ≠ 1 := by
  have hb0 : b ≠ 0 := norm_pos_iff.1 (by rw [h1]; exact one_pos)
  have e : expMul b (B i) * expMul b w * expMul b b ^ l = expMul b (B i + w + l * b) := by
    rw [expMul_add_right, expMul_add_right]; congr 1
    unfold expMul; rw [← exp_int_mul]; congr 1; ring
  rw [e, Ne, expMul_eq_one_iff hb0]
  rintro ⟨n, hn⟩
  refine h i (l - n) ?_
  have := congrArg re hn
  have e1 : ∀ (k : ℤ) (c : ℂ), (k * c).re = k * c.re := fun k c => by simp
  rw [add_re, add_re, e1, e1, (inv_re_of_norm h1).1, hw] at this
  push_cast; linarith

/-- **The step factors on the line.** -/
theorem exists_steps_le (h1 : ‖b‖ = 1) (hr : 0 < b.re) (hi : 0 < b.im) (h : OffGrid b B x) (z : ℂ) :
    ∃ C > 0, ∀ (y : ℝ) (N : ℕ), ‖steps b z A B (x + y * I) N‖ ≤
      C * (‖expMul b z‖ * max 1 ‖∏ i, expMul b (A i) / expMul b (B i)‖) ^ N := by
  have hq0 : expMul b b ≠ 0 := expMul_ne_zero _ _
  let K : Set ℂ := (fun y : ℝ => expMul b (x + y * I)) '' Icc 0 (2 * b.im)
  have hK : IsCompact K := isCompact_Icc.image (by unfold expMul; fun_prop)
  obtain ⟨C, hC, hle⟩ := QRatio.exists_prod_ratio_le (a := fun i => expMul b (A i)) (b := fun i => expMul b (B i)) hq0
    (norm_expMul_self_lt_one hr hi) (fun i => expMul_ne_zero _ _) (fun i => expMul_ne_zero _ _) hK
    (by rintro _ ⟨y, -, rfl⟩; exact expMul_ne_zero _ _) (by
      rintro i _ ⟨y, -, rfl⟩ l
      exact h.ne_one h1 i (by simp) l)
  refine ⟨C, hC, fun y N => ?_⟩
  -- reduce `y` modulo `2 Im b`
  have hp : 0 < 2 * b.im := by linarith
  set k : ℤ := ⌊y / (2 * b.im)⌋
  set y₀ : ℝ := y - k * (2 * b.im)
  have hy₀ : y₀ ∈ Icc 0 (2 * b.im) := by
    have e1 := Int.floor_le (y / (2 * b.im))
    have e2 := (Int.lt_floor_add_one (y / (2 * b.im))).le
    rw [le_div_iff₀ hp] at e1
    rw [div_le_iff₀ hp] at e2
    constructor <;> simp only [y₀, k] <;> linarith
  have hbb : b - b⁻¹ = 2 * b.im * I := by
    apply Complex.ext <;> simp [(inv_re_of_norm h1).1, (inv_re_of_norm h1).2]; ring
  have hw : expMul b (x + y * I) = expMul b (x + y₀ * I) * expMul b b ^ k := by
    have e : (x + y * I : ℂ) = x + y₀ * I + (k * b - k * b⁻¹) := by
      rw [← mul_sub, hbb]; simp only [y₀]; push_cast; ring
    have hb0 := ne_zero_of_re_pos hr
    rw [e, expMul_add_right]
    congr 1
    unfold expMul
    rw [← exp_int_mul, sub_mul, exp_sub, show (k * b⁻¹ : ℂ) * (2 * Real.pi * I * b) = k * (2 * Real.pi * I) by
      field_simp, exp_int_mul_two_pi_mul_I, div_one]
    congr 1; ring
  have hs := hle _ ⟨y₀, hy₀, rfl⟩ (k - 1) N
  rw [steps, norm_mul, norm_pow, mul_pow, mul_left_comm]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  refine le_trans (le_of_eq ?_) hs
  congr 1
  refine Finset.prod_congr rfl fun s _ => Finset.prod_congr rfl fun i _ => ?_
  have e2 : ∀ c, expMul b (x + y * I + c) * (expMul b b)⁻¹ ^ (s + 1) =
      expMul b c * expMul b (x + y₀ * I) * expMul b b ^ (k - 1 - s) := fun c => by
    rw [expMul_add_right, hw, show k - 1 - (s : ℤ) = k - (s + 1 : ℕ) by push_cast; ring, zpow_sub₀ hq0, zpow_natCast,
      inv_pow]
    field_simp
  rw [e2, e2]

/-- **The integral over far left lines.** -/
theorem tendsto_lineIntegral (h1 : ‖b‖ = 1) (hr : 0 < b.re) (hi : 0 < b.im) (h : OffGrid b B x) (hx : Offset b A B x)
    (h0 : z.re < 0) (hz : (∑ j, B j - ∑ i, A i).re < z.re) (c1 : ‖expMul b z‖ < 1)
    (c2 : ‖expMul b (z - (∑ j, B j - ∑ i, A i))‖ < 1) :
    Tendsto (fun N : ℕ => SeparatedContour.lineIntegral (integrand b z A B) ((x - N * b.re : ℝ) : ℂ) I) atTop (𝓝 0) := by
  obtain ⟨C, hC, hle⟩ := exists_steps_le (A := A) h1 hr hi h z
  have hint := integrable_line hr h0 hz hx
  set r := ‖expMul b z‖ * max 1 ‖∏ i, expMul b (A i) / expMul b (B i)‖
  have hr1 : r < 1 := by
    have e : expMul b (z - (∑ j, B j - ∑ i, A i)) = expMul b z * ∏ i, expMul b (A i) / expMul b (B i) := by
      rw [Finset.prod_div_distrib, sub_eq_add_neg, expMul_add_right]; congr 1
      unfold expMul; rw [← exp_sum, ← exp_sum, ← exp_sub, ← Finset.sum_mul, ← Finset.sum_mul]; congr 1; ring
    rw [e, norm_mul] at c2
    simp only [r]
    rcases max_choice 1 ‖∏ i, expMul b (A i) / expMul b (B i)‖ with h' | h' <;> rw [h']
    exacts [by rwa [mul_one], c2]
  have hr0 : 0 ≤ r := by positivity
  have eq : ∀ N : ℕ, SeparatedContour.lineIntegral (integrand b z A B) ((x - N * b.re : ℝ) : ℂ) I =
      ∫ s : ℝ, steps b z A B (x + s * I) N * integrand b z A B (x + s * I) * I := fun N => by
    rw [SeparatedContour.lineIntegral, ← integral_sub_right_eq_self _ (N * b.im)]
    refine integral_congr_ae (Eventually.of_forall fun s => ?_)
    have e : ((x - N * b.re : ℝ) + (s - N * b.im : ℝ) * I : ℂ) = x + s * I - N * b := by
      apply Complex.ext <;> simp
    simp only [e]
    rw [integrand_sub_nat_mul hr (Or.inl rfl) (not_mem_rightPoles hr hx.1 (by simp)) N
      (fun n _ => h.not_left h1 ⟨-(n + 1 : ℕ), by simp; ring⟩) (fun n _ i => ?_), steps]
    have := h.ne_one h1 i (w := x + s * I) (by simp) (-(n + 1 : ℕ))
    rw [expMul_add_right, inv_pow, ← zpow_natCast, ← zpow_neg, mul_comm (expMul b (x + s * I))]
    exact sub_ne_zero.2 this.symm
  simp only [eq]
  refine squeeze_zero_norm (a := fun N => r ^ N * (C * ∫ s : ℝ, ‖integrand b z A B (x + s * I)‖)) (fun N => ?_)
    (by simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1).mul_const (C * ∫ s : ℝ, ‖integrand b z A B (x + s * I)‖))
  beta_reduce
  rw [← mul_assoc, ← integral_const_mul]
  refine norm_integral_le_of_norm_le (hint.norm.const_mul _) (Eventually.of_forall fun s => ?_)
  rw [norm_mul, norm_I, mul_one, norm_mul]
  gcongr
  exact (hle s N).trans_eq (mul_comm _ _)

end Complex.Faddeev
