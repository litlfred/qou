/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.HasDerivAtGaussPoly

/-!
# Scaling the polynomial-Gaussian derivative tower

With `S_s q = q(sX)`: `gaussD (s²) (S_s q) = s · S_s (gaussD 1 q)`, hence
`gaussDIter (s²) (S_s q) k = s^k · S_s (gaussDIter 1 q k)`. Purely algebraic in `ℝ[X]`. Together with
`gaussPoly (s²) (S_s q) x = gaussPoly 1 q (s x)` it reduces every derivative bound for
`x^m e^{−a x²}` to one fixed number per `m` times the right power of `a = s²`. Used for the
`K·N^{−3/2}` form of the 4₁ `1/N` cut.

Archimedean step: T3 gaussDIter_scale
-/

namespace MathlibExt

open Polynomial

theorem gaussDIter_scale (s : ℝ) (q : ℝ[X]) (k : ℕ) :
    gaussDIter (s ^ 2) (q.comp (C s * X)) k = C (s ^ k) * (gaussDIter 1 q k).comp (C s * X) := by
  induction k with
  | zero => simp [gaussDIter]
  | succ k ih =>
    simp only [gaussDIter]
    rw [ih]
    unfold gaussD
    rw [derivative_mul, derivative_C, zero_mul, zero_add, derivative_comp,
      derivative_mul, derivative_C, derivative_X, zero_mul, zero_add, mul_one]
    simp only [sub_comp, mul_comp, C_comp, X_comp]
    rw [pow_succ]
    simp only [C_mul, map_pow, map_one, mul_one]
    ring

end MathlibExt
