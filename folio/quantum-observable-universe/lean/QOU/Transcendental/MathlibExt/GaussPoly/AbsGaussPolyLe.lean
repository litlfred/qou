/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.HasDerivAtGaussPoly
import QOU.Transcendental.MathlibExt.GaussPoly.AbsPowMulExpLe
import Mathlib.Algebra.Polynomial.Eval.Degree

/-!
# A uniform bound for polynomial times Gaussian

For `a > 0`:

* `x^{2k} e^{−a x²} ≤ k!/a^k` (from `y^k/k! ≤ e^y` at `y = a x²`);
* `|x|^{2k+1} e^{−a x²} ≤ (k!/a^k + (k+1)!/a^{k+1}·a)/(2√a)` (from `2√a|x| ≤ 1 + a x²`).

Both are homogeneous of the right weight `a^{−i/2}` in `x^i`, so a polynomial `q` gets
`|q(x)| e^{−a x²} ≤ ∑_i |q_i| · gaussPowBound a i`, uniformly in `x`.  This is the `M` that the
composite Euler–Maclaurin rule needs for the fourth derivative of `x^m e^{−a x²}`
(stage 3 of the 4₁ `1/N` fixed-order cut).

Archimedean step: T3 abs_gaussPoly_le
-/

namespace MathlibExt

open Real Polynomial

/-- `|q(x)| e^{−a x²} ≤ ∑_i |q_i| · gaussPowBound a i`, uniformly in `x`. -/
theorem abs_gaussPoly_le {a : ℝ} (ha : 0 < a) (q : ℝ[X]) (x : ℝ) :
    |gaussPoly a q x|
      ≤ ∑ i ∈ Finset.range (q.natDegree + 1), |q.coeff i| * gaussPowBound a i := by
  unfold gaussPoly
  rw [eval_eq_sum_range, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [abs_mul, abs_mul, abs_pow, abs_of_pos (Real.exp_pos _), mul_assoc]
  exact mul_le_mul_of_nonneg_left (abs_pow_mul_exp_le ha i x) (abs_nonneg _)

end MathlibExt
