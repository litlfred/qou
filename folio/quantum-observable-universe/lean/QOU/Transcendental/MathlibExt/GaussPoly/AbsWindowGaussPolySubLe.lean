/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsWindowMomentSubLe
import QOU.Transcendental.MathlibExt.GaussPoly.HasDerivAtGaussPoly
import Mathlib.Algebra.Polynomial.Eval.Degree

/-!
# Window integral of a polynomial-Gaussian against its whole-line value

`|∫_α^β p(x) e^{−a x²} dx − ∑_i p_i μ_i| ≤ ∑_i |p_i| · gaussMomentErr a α β i`, by linearity from
`abs_window_moment_sub_le`.  The whole-line value `∑_i p_i μ_i` is a finite algebraic expression in
the coefficients, `1/a` and `√(π/a)`.  Stage 3 of the 4₁ `1/N` fixed-order cut.

Archimedean step: T3 abs_window_gaussPoly_sub_le
-/

namespace MathlibExt

open Real Polynomial MeasureTheory intervalIntegral

theorem abs_window_gaussPoly_sub_le {a α β : ℝ} (ha : 0 < a) (hα : α < 0) (hβ : 0 < β)
    (p : ℝ[X]) :
    |(∫ x in α..β, gaussPoly a p x)
        - ∑ i ∈ Finset.range (p.natDegree + 1), p.coeff i * gaussMomentLine a i|
      ≤ ∑ i ∈ Finset.range (p.natDegree + 1), |p.coeff i| * gaussMomentErr a α β i := by
  have hfun : (fun x => gaussPoly a p x)
      = fun x => ∑ i ∈ Finset.range (p.natDegree + 1),
          p.coeff i * (x ^ i * Real.exp (-a * x ^ 2)) := by
    funext x
    unfold gaussPoly
    rw [eval_eq_sum_range, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [hfun, intervalIntegral.integral_finset_sum (fun i _ => by
    apply Continuous.intervalIntegrable; fun_prop), ← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [intervalIntegral.integral_const_mul, ← mul_sub, abs_mul]
  exact mul_le_mul_of_nonneg_left (abs_window_moment_sub_le ha hα hβ i) (abs_nonneg _)

end MathlibExt
