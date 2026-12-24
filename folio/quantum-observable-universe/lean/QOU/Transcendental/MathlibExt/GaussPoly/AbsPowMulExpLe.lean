/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.PowTwoMulMulExpLe
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `|x|^i e^{−a x²} ≤ gaussPowBound a i`

Even `i = 2k`: `k!/a^k`.  Odd `i = 2k+1`: `(k!/a^k + (k+1)!/a^{k+1}·a)/(2√a)`, from
`2√a|x| ≤ 1 + a x²`.  Both have the homogeneous weight `a^{−i/2}`.
Stage 3 of the 4₁ `1/N` fixed-order cut.

Archimedean step: T3 abs_pow_mul_exp_le
-/

namespace MathlibExt

open Real

/-- The bound for `|x|^i e^{−a x²}`, by parity of `i`. -/
noncomputable def gaussPowBound (a : ℝ) (i : ℕ) : ℝ :=
  if i % 2 = 0 then ((i / 2).factorial : ℝ) / a ^ (i / 2)
  else (((i / 2).factorial : ℝ) / a ^ (i / 2)
      + ((i / 2 + 1).factorial : ℝ) / a ^ (i / 2 + 1) * a) / (2 * Real.sqrt a)

/-- `|x|^i e^{−a x²} ≤ gaussPowBound a i` for `a > 0`. -/
theorem abs_pow_mul_exp_le {a : ℝ} (ha : 0 < a) (i : ℕ) (x : ℝ) :
    |x| ^ i * Real.exp (-a * x ^ 2) ≤ gaussPowBound a i := by
  unfold gaussPowBound
  rcases Nat.even_or_odd' i with ⟨k, rfl | rfl⟩
  · have h2 : 2 * k % 2 = 0 := by omega
    have h3 : 2 * k / 2 = k := by omega
    rw [if_pos h2, h3, pow_mul, sq_abs, ← pow_mul]
    exact pow_two_mul_mul_exp_le ha k x
  · have h2 : ¬ (2 * k + 1) % 2 = 0 := by omega
    have h3 : (2 * k + 1) / 2 = k := by omega
    rw [if_neg h2, h3]
    have hs : 0 < Real.sqrt a := Real.sqrt_pos.mpr ha
    have hss : Real.sqrt a ^ 2 = a := Real.sq_sqrt ha.le
    have hamgm : 2 * Real.sqrt a * |x| ≤ 1 + a * x ^ 2 := by
      nlinarith [sq_nonneg (Real.sqrt a * |x| - 1), sq_abs x]
    have hE := pow_two_mul_mul_exp_le ha k x
    have hE1 := pow_two_mul_mul_exp_le ha (k + 1) x
    have hx2k : |x| ^ (2 * k) = x ^ (2 * k) := by rw [pow_mul, sq_abs, ← pow_mul]
    have hexp := (Real.exp_pos (-a * x ^ 2)).le
    have hx0 : 0 ≤ x ^ (2 * k) := by rw [← hx2k]; positivity
    rw [le_div_iff₀ (by positivity)]
    have key : |x| ^ (2 * k + 1) * Real.exp (-a * x ^ 2) * (2 * Real.sqrt a)
        ≤ x ^ (2 * k) * Real.exp (-a * x ^ 2)
          + x ^ (2 * (k + 1)) * Real.exp (-a * x ^ 2) * a := by
      have : |x| ^ (2 * k + 1) * (2 * Real.sqrt a) = x ^ (2 * k) * (2 * Real.sqrt a * |x|) := by
        rw [pow_succ, hx2k]; ring
      have h22 : x ^ (2 * (k + 1)) = x ^ (2 * k) * x ^ 2 := by ring
      calc |x| ^ (2 * k + 1) * Real.exp (-a * x ^ 2) * (2 * Real.sqrt a)
          = x ^ (2 * k) * (2 * Real.sqrt a * |x|) * Real.exp (-a * x ^ 2) := by
            rw [← this]; ring
        _ ≤ x ^ (2 * k) * (1 + a * x ^ 2) * Real.exp (-a * x ^ 2) := by
            apply mul_le_mul_of_nonneg_right _ hexp
            exact mul_le_mul_of_nonneg_left hamgm hx0
        _ = _ := by rw [h22]; ring
    have := mul_le_mul_of_nonneg_right hE1 ha.le
    linarith

end MathlibExt
