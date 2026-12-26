/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.GaussDIterScale

/-!
# Derivatives of `x^i e^{−s²x²}` by scaling

`(d/dx)^k (x^i e^{−s²x²}) = s^{k−i} · H_{i,k}(s x) e^{−(s x)²}`, with `H_{i,k} = gaussDIter 1 (X^i) k`
a fixed polynomial: in the notation of this folder,

  `gaussPoly (s²) (gaussDIter (s²) (X^i) k) x = s^k (s^i)⁻¹ · gaussPoly 1 (gaussDIter 1 (X^i) k) (s x)`.

So a bound on the fixed function `gaussPoly 1 (gaussDIter 1 (X^i) k)` gives every `s`. Used for the
Euler–Maclaurin constant in the `K·N^{−3/2}` form of the 4₁ `1/N` cut.

Archimedean step: T3 gaussPoly_gaussDIter_X_pow_scale
-/

namespace MathlibExt

open Polynomial

theorem gaussPoly_gaussDIter_X_pow_scale {s : ℝ} (hs : s ≠ 0) (i k : ℕ) (x : ℝ) :
    gaussPoly (s ^ 2) (gaussDIter (s ^ 2) (X ^ i) k) x
      = s ^ k * (s ^ i)⁻¹ * gaussPoly 1 (gaussDIter 1 (X ^ i) k) (s * x) := by
  -- linearity of the tower in a constant factor
  have hlin : ∀ (a c : ℝ) (q : ℝ[X]) (k : ℕ),
      gaussDIter a (C c * q) k = C c * gaussDIter a q k := by
    intro a c q k
    induction k with
    | zero => rfl
    | succ k ih =>
      simp only [gaussDIter]
      rw [ih]
      unfold gaussD
      rw [derivative_mul, derivative_C, zero_mul, zero_add]
      ring
  have hX : (X ^ i : ℝ[X]) = C ((s ^ i)⁻¹) * (X ^ i).comp (C s * X) := by
    rw [pow_comp, X_comp, mul_pow, ← C_pow, ← mul_assoc, ← C_mul,
      inv_mul_cancel₀ (pow_ne_zero i hs), C_1, one_mul]
  conv_lhs => rw [hX, hlin, gaussDIter_scale]
  unfold gaussPoly
  simp only [eval_mul, eval_C, eval_comp, eval_X]
  rw [show -(s ^ 2) * x ^ 2 = -1 * (s * x) ^ 2 by ring]
  ring

end MathlibExt
