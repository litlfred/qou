import QOU.Core.QPochhammerPoleCount
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# The zeros of `(x; q)_n` are not a cusp condition, and `Φ_n(x; q)` has no volume as its limit

Write `(x; q)_n = ∏_{k<n} (1 − x qᵏ)` and `Φ_n = 1/(x; q)_n`.

* The equation `(x; q)_n = 0` depends on `x`. So it is not equivalent to a condition that does
  not mention `x`, such as the completeness of a cusp (`no_condition_free_of_x`).
* For real `q` every complex root is real, so no root lies in the upper half plane, where the
  shapes of ideal tetrahedra lie (`root_im_eq_zero`).
* For real `q > 1` and `x ≠ 0`, `Φ_n(x; q) → 0` as `n → ∞`, so the limit is not the volume of an
  ideal tetrahedron, nor any other nonzero number (`tendsto_inv_qDenom`, `not_tendsto_volume`).
-/

namespace QOU.Transcendental.MassTheory.QProductZerosNotCusps

open QOU.Core.QPochhammerPoleCount Filter Topology

/-- For `n ≥ 1` no proposition `P` that is free of `x` is equivalent to `(x; q)_n = 0`. -/
theorem no_condition_free_of_x {K : Type*} [CommRing K] [IsDomain K] (q : K) {n : ℕ}
    (hn : 1 ≤ n) (P : Prop) : ¬ ∀ x : K, qDenom q x n = 0 ↔ P := by
  intro h
  have h1 : qDenom q 1 n = 0 := (qDenom_eq_zero_iff q 1 n).2 ⟨0, hn, by simp⟩
  have h0 : qDenom q 0 n ≠ 0 := by simp [qDenom]
  exact h0 ((h 0).2 ((h 1).1 h1))

/-- For real `q` every complex root of `(x; q)_n` is real. -/
theorem root_im_eq_zero (q : ℝ) (x : ℂ) {n : ℕ} (h : qDenom (q : ℂ) x n = 0) : x.im = 0 := by
  obtain ⟨k, -, hk⟩ := (qDenom_eq_zero_iff (q : ℂ) x n).1 h
  have hre := congrArg Complex.re hk
  have him := congrArg Complex.im hk
  rw [← Complex.ofReal_pow] at hre him
  simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, mul_zero,
    sub_zero, zero_add, Complex.one_re, Complex.one_im] at hre him
  rcases mul_eq_zero.1 him with h0 | h0
  · exact h0
  · rw [h0] at hre; simp at hre

theorem qDenom_succ {K : Type*} [CommRing K] (q x : K) (n : ℕ) :
    qDenom q x (n + 1) = qDenom q x n * (1 - x * q ^ n) := Finset.prod_range_succ _ _

/-- For `q > 1` and `x ≠ 0`, `1/(x; q)_n` tends to `0`. -/
theorem tendsto_inv_qDenom {q x : ℝ} (hq : 1 < q) (hx : x ≠ 0) :
    Tendsto (fun n => (qDenom q x n)⁻¹) atTop (𝓝 0) := by
  have hpow : Tendsto (fun n : ℕ => |x| * q ^ n) atTop atTop :=
    (tendsto_pow_atTop_atTop_of_one_lt hq).const_mul_atTop (abs_pos.2 hx)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hpow.eventually_ge_atTop 3)
  have hfac : ∀ n, N ≤ n → |(1 - x * q ^ n)⁻¹| ≤ 1 / 2 := by
    intro n hn
    have h3 := hN n hn
    have ha : |x * q ^ n| = |x| * q ^ n := by
      rw [abs_mul, abs_of_pos (pow_pos (zero_lt_one.trans hq) n)]
    have h2 : 2 ≤ |1 - x * q ^ n| := by
      have := abs_sub_abs_le_abs_sub (x * q ^ n) 1
      rw [abs_sub_comm, abs_one] at this
      linarith [ha]
    rw [abs_inv, one_div]
    exact inv_anti₀ (by norm_num) h2
  have hb : ∀ m, |(qDenom q x (m + N))⁻¹| ≤ |(qDenom q x N)⁻¹| * (1 / 2) ^ m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [show m + 1 + N = m + N + 1 by ring, qDenom_succ, mul_inv, abs_mul, pow_succ, ← mul_assoc]
      exact mul_le_mul ih (hfac _ (by omega)) (abs_nonneg _) (by positivity)
  rw [← tendsto_add_atTop_iff_nat N]
  refine squeeze_zero_norm hb ?_
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ))
    (by norm_num) (by norm_num)).const_mul |(qDenom q x N)⁻¹|

/-- So the limit is not a nonzero number `V`, such as the volume of an ideal tetrahedron. -/
theorem not_tendsto_volume {q x V : ℝ} (hq : 1 < q) (hx : x ≠ 0) (hV : V ≠ 0) :
    ¬ Tendsto (fun n => (qDenom q x n)⁻¹) atTop (𝓝 V) := fun h =>
  hV (tendsto_nhds_unique h (tendsto_inv_qDenom hq hx))

end QOU.Transcendental.MassTheory.QProductZerosNotCusps
