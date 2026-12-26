/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Topology.Algebra.Polynomial
import QOU.Transcendental.MathlibExt.GaussPoly.AbsGaussPolyLe
import QOU.Transcendental.MathlibExt.CompositeEulerMaclaurin

/-!
# Discrete vs continuous polynomial-Gaussian moments on a window

For `g(x) = p(x) e^{−a x²}` and integer steps from `α` to `α + K`,

  `|∫_α^{α+K} g − (∑_{j=0}^K g(α+j) − (g(α)+g(α+K))/2 − (g′(α+K) − g′(α))/12)|
     ≤ K · M₄ / 720`,

with `M₄ = ∑_i |(gaussD⁴ p)_i| · gaussPowBound a i`.  The derivatives are the algebraic tower
`gaussDIter`, and `M₄` is the uniform polynomial-Gaussian bound, so the whole right side is an
explicit closed form.  For `p = X^m` and `a ≍ 1/N`, `M₄ ≍ a^{2 − m/2}`: the discretisation error
of the `m`-th moment is two orders of `a` below the moment itself (times the window length).

Stage 3 of the 4₁ `1/N` fixed-order cut
(`docs/audits/2026-12-18-fourone-one-over-n-cut-plan.md`).

Archimedean step: T3 abs_integral_sub_sum_gaussPoly_le
-/

namespace MathlibExt

open Real Polynomial

theorem abs_integral_sub_sum_gaussPoly_le {a : ℝ} (ha : 0 < a) (p : ℝ[X]) (α : ℝ) (K : ℕ) :
    |(∫ x in α..(α + K), gaussPoly a p x)
        - ((∑ j ∈ Finset.range (K + 1), gaussPoly a p (α + j))
           - (gaussPoly a p α + gaussPoly a p (α + K)) / 2
           - (gaussPoly a (gaussDIter a p 1) (α + K)
              - gaussPoly a (gaussDIter a p 1) α) / 12)|
      ≤ (K : ℝ) * (∑ i ∈ Finset.range ((gaussDIter a p 4).natDegree + 1),
            |(gaussDIter a p 4).coeff i| * gaussPowBound a i) / 720 := by
  have h := abs_integral_sub_composite_le (g := gaussPoly a (gaussDIter a p 0))
    (g₁ := gaussPoly a (gaussDIter a p 1)) (g₂ := gaussPoly a (gaussDIter a p 2))
    (g₃ := gaussPoly a (gaussDIter a p 3)) (g₄ := gaussPoly a (gaussDIter a p 4))
    (a := α) (h := 1) (M := ∑ i ∈ Finset.range ((gaussDIter a p 4).natDegree + 1),
            |(gaussDIter a p 4).coeff i| * gaussPowBound a i) one_pos K
    (fun x _ => hasDerivAt_gaussPoly a (gaussDIter a p 0) x)
    (fun x _ => hasDerivAt_gaussPoly a (gaussDIter a p 1) x)
    (fun x _ => hasDerivAt_gaussPoly a (gaussDIter a p 2) x)
    (fun x _ => hasDerivAt_gaussPoly a (gaussDIter a p 3) x)
    (by unfold gaussPoly; exact (Polynomial.continuous _).mul (by fun_prop) : Continuous (gaussPoly a (gaussDIter a p 4))).continuousOn
    (fun x _ => abs_gaussPoly_le ha _ x)
  simp only [mul_one, one_pow, one_mul, gaussDIter] at h ⊢
  convert h using 3
  ring

end MathlibExt
