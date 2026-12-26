/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.NormCharPlancherelSubLe

/-!
# The characteristic function in the normalised variable

Archimedean step: T3 `norm_charFun_ratio_sub_le`
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification

/-- The characteristic function of the variable, for `t² ≤ n`. -/
theorem norm_charFun_ratio_sub_le {n : ℕ} (hn : 0 < n) {t : ℝ} (ht : t ^ 2 ≤ n) :
    ‖charPlancherel n (t * (√2 / n)) - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ 4 / √n * |t| := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hr : 0 < √(n : ℝ) := Real.sqrt_pos.2 hn0
  have hr2 : √(n : ℝ) ^ 2 = n := Real.sq_sqrt hn0.le
  have h2 : √2 ^ 2 = (2 : ℝ) := Real.sq_sqrt zero_le_two
  have hs2 : √2 ≤ (71 / 50 : ℝ) := Real.sqrt_le_iff.2 ⟨by norm_num, by norm_num⟩
  have e1 : (t * (√2 / n)) ^ 2 * n = 2 * (t ^ 2 / n) := by
    rw [mul_pow, div_pow, h2]; field_simp
  have hu : t ^ 2 / n ≤ 1 := (div_le_one hn0).2 ht
  have hu0 : 0 ≤ t ^ 2 / n := by positivity
  have h := norm_charPlancherel_sub_le hn (s := t * (√2 / n)) (by rw [e1]; linarith)
  rw [e1] at h
  have e3 : |t * (√2 / n)| * √n = √2 * (|t| / √n) := by
    rw [abs_mul, abs_of_nonneg (show 0 ≤ √2 / (n : ℝ) by positivity)]
    field_simp
    rw [hr2]
  rw [e3] at h
  -- `t²/n ≤ |t|/√n`
  have hv0 : 0 ≤ |t| / √n := by positivity
  have hv2 : (|t| / √n) ^ 2 = t ^ 2 / n := by rw [div_pow, hr2, sq_abs]
  have hv1 : |t| / √n ≤ 1 := by
    by_contra hc
    nlinarith [not_le.1 hc]
  have hv : t ^ 2 / n ≤ |t| / √n := by rw [← hv2]; nlinarith
  -- the exponents
  have hexp : |Real.exp (-(2 * (t ^ 2 / n) * (n - 1) / 4)) - Real.exp (-t ^ 2 / 2)| ≤
      t ^ 2 / n / 2 := by
    have e4 : -t ^ 2 / 2 = -(2 * (t ^ 2 / n) * (n - 1) / 4) - t ^ 2 / n / 2 := by
      field_simp; ring
    rw [e4, sub_eq_add_neg (-(2 * (t ^ 2 / n) * (n - 1) / 4)), Real.exp_add]
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have a1 : Real.exp (-(2 * (t ^ 2 / n) * (n - 1) / 4)) ≤ 1 := by
      rw [Real.exp_le_one_iff]
      have := mul_nonneg hu0 (sub_nonneg.2 hn1)
      nlinarith
    have a0 := Real.exp_pos (-(2 * (t ^ 2 / n) * (n - 1) / 4))
    have b1 := Real.add_one_le_exp (-(t ^ 2 / n / 2))
    have b2 : Real.exp (-(t ^ 2 / n / 2)) ≤ 1 := by rw [Real.exp_le_one_iff]; linarith
    rw [abs_le]; constructor <;> nlinarith
  have hsplit := norm_sub_le_norm_sub_add_norm_sub (charPlancherel n (t * (√2 / n)))
    (Real.exp (-(2 * (t ^ 2 / n) * (n - 1) / 4)) : ℂ) (Real.exp (-t ^ 2 / 2) : ℂ)
  rw [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at hsplit
  have e5 : 4 / √(n : ℝ) * |t| = 4 * (|t| / √n) := by ring
  rw [e5]
  have hm : √2 * (|t| / √n) ≤ 71 / 50 * (|t| / √n) := mul_le_mul_of_nonneg_right hs2 hv0
  linarith

end QOU.BraidKnot.PlancherelContentMoments
