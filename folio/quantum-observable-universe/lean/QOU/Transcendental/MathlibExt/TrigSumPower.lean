/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Powers of a centred trigonometric sum

Let `v_b` take finitely many real values with weights `p_b` of sum one and mean zero. Then
`(∑ p_b e^{i v_b / √n})ⁿ → e^{-V/2}` with `V = ∑ p_b v_b²`: the central limit theorem for
characteristic functions, for independent letters from a finite alphabet.

Each term satisfies `n (e^{i v / √n} - 1 - i v / √n) → -v² / 2`, and `(1 + zₙ)ⁿ → e^z` when
`n zₙ → z`.

Archimedean step: T3 `tendsto_trigSum_pow`

-- Ref: [billingsley1995] §27
-/

set_option autoImplicit false

open Finset Filter Topology

namespace Complex

theorem tendsto_mul_exp_sub (v : ℝ) :
    Tendsto (fun n : ℕ => (n : ℂ) * (exp ((v / √n : ℝ) * I) - 1 - (v / √n : ℝ) * I)) atTop
      (𝓝 (-(v ^ 2 / 2 : ℝ))) := by
  have hs : Tendsto (fun n : ℕ => (√n)⁻¹) atTop (𝓝 0) := by
    simpa [Real.sqrt_inv, Function.comp_def] using
      (Real.continuous_sqrt.tendsto 0).comp (tendsto_inverse_atTop_nhds_zero_nat)
  have hv : Tendsto (fun n : ℕ => |v| * (√n)⁻¹) atTop (𝓝 0) := by simpa using hs.const_mul |v|
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun n => norm_nonneg _) ?_
    (by simpa using hs.const_mul (|v| ^ 3))
  filter_upwards [eventually_gt_atTop 0, hv.eventually_le_const one_pos] with n hn hle
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  have hr : 0 < √(n : ℝ) := Real.sqrt_pos.mpr hn'
  have hss : √(n : ℝ) * √n = n := Real.mul_self_sqrt hn'.le
  set x : ℂ := (v / √n : ℝ) * I with hx
  have hxn : ‖x‖ = |v| * (√n)⁻¹ := by
    rw [hx, norm_mul, norm_I, mul_one, norm_real, Real.norm_eq_abs, abs_div, abs_of_pos hr,
      div_eq_mul_inv]
  have hx2 : (n : ℂ) * (x ^ 2 / 2) = (-(v ^ 2 / 2 : ℝ) : ℂ) := by
    have h1 : (n : ℝ) * (v / √n) ^ 2 = v ^ 2 := by
      rw [div_pow, sq √(n : ℝ), hss]; field_simp
    rw [hx, mul_pow, I_sq, ← ofReal_pow]
    calc (n : ℂ) * (((v / √n) ^ 2 : ℝ) * -1 / 2) = -(((n : ℝ) * (v / √n) ^ 2 : ℝ) : ℂ) / 2 := by
          push_cast; ring
      _ = _ := by rw [h1]; push_cast; ring
  have hb := exp_bound (x := x) (by rw [hxn]; exact hle) (n := 3) (by norm_num)
  rw [sum_range_succ, sum_range_succ, sum_range_one] at hb
  have e : (n : ℂ) * (exp x - 1 - x) - (-(v ^ 2 / 2 : ℝ) : ℂ) =
      n * (exp x - (x ^ 0 / (Nat.factorial 0 : ℂ) + x ^ 1 / (Nat.factorial 1 : ℂ) +
        x ^ 2 / (Nat.factorial 2 : ℂ))) := by
    rw [← hx2]
    simp [Nat.factorial]
    ring
  rw [e, norm_mul, norm_natCast]
  refine (mul_le_mul_of_nonneg_left hb hn'.le).trans ?_
  rw [hxn]
  have h4 : ((Nat.succ 3 : ℕ) : ℝ) * ((Nat.factorial 3 : ℝ) * (3 : ℕ))⁻¹ ≤ 1 := by
    norm_num [Nat.factorial]
  calc (n : ℝ) * ((|v| * (√n)⁻¹) ^ 3 *
        (((Nat.succ 3 : ℕ) : ℝ) * ((Nat.factorial 3 : ℝ) * (3 : ℕ))⁻¹))
      ≤ n * ((|v| * (√n)⁻¹) ^ 3 * 1) := by gcongr
    _ = (n * ((√n)⁻¹ * (√n)⁻¹)) * (|v| ^ 3 * (√n)⁻¹) := by ring
    _ = |v| ^ 3 * (√n)⁻¹ := by
        rw [← mul_inv, hss, mul_inv_cancel₀ hn'.ne', one_mul]

/-- **Powers of a centred trigonometric sum.** -/
theorem tendsto_trigSum_pow {ι : Type*} (s : Finset ι) (p v : ι → ℝ) (hp : ∑ b ∈ s, p b = 1)
    (hv : ∑ b ∈ s, p b * v b = 0) :
    Tendsto (fun n : ℕ => (∑ b ∈ s, (p b : ℂ) * exp ((v b / √n : ℝ) * I)) ^ n) atTop
      (𝓝 (exp (-((∑ b ∈ s, p b * v b ^ 2) / 2 : ℝ)))) := by
  have h := tendsto_finset_sum s fun b _ => (tendsto_mul_exp_sub (v b)).const_mul (p b : ℂ)
  have hz : Tendsto (fun n : ℕ => (n : ℂ) * ((∑ b ∈ s, (p b : ℂ) * exp ((v b / √n : ℝ) * I)) - 1))
      atTop (𝓝 (-((∑ b ∈ s, p b * v b ^ 2) / 2 : ℝ))) := by
    refine (h.congr fun n => ?_).trans (le_of_eq ?_)
    · have h1 : ∑ b ∈ s, (p b : ℂ) = 1 := by exact_mod_cast hp
      have h2 : ∑ b ∈ s, (p b : ℂ) * ((v b / √n : ℝ) * I) = 0 := by
        have : ∑ b ∈ s, (p b : ℂ) * ((v b / √n : ℝ) * I) =
            ((∑ b ∈ s, p b * v b) / √n : ℝ) * I := by
          push_cast; rw [sum_div, sum_mul]; exact sum_congr rfl fun b _ => by ring
        rw [this, hv]; simp
      calc _ = (n : ℂ) * ((∑ b ∈ s, (p b : ℂ) * exp ((v b / √n : ℝ) * I)) - ∑ b ∈ s, (p b : ℂ) -
            ∑ b ∈ s, (p b : ℂ) * ((v b / √n : ℝ) * I)) := by
            rw [← sum_sub_distrib, ← sum_sub_distrib, mul_sum]
            exact sum_congr rfl fun b _ => by ring
        _ = _ := by rw [h1, h2, sub_zero]
    · congr 1
      push_cast
      rw [sum_div, ← sum_neg_distrib]
      exact sum_congr rfl fun b _ => by ring
  refine (tendsto_one_add_pow_exp_of_tendsto hz).congr fun n => ?_
  rw [add_sub_cancel]

end Complex
