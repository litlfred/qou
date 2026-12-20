/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.CompositeGaussPoly
import QOU.Transcendental.MathlibExt.GaussPoly.AbsGaussPolyLeHalfDecay

/-!
# Window sum of a polynomial-Gaussian against its window integral

For `g = p · e^{−a x²}`, `a > 0`, and integer steps from `α` to `β = α + K`:

  `|∑_{j=0}^K g(α+j) − ∫_α^β g|
     ≤ K·M₄/720 + (C₀/2 + C₁/12)·(e^{−aα²/2} + e^{−aβ²/2})`,

with `M₄` the uniform bound of the fourth derivative (`abs_gaussPoly_le`) and `C₀, C₁` the
half-decay constants of `p` and of `gaussD a p` (`abs_gaussPoly_le_half_decay`).  Every constant is
an explicit finite sum over polynomial coefficients.  Stage 3 of the 4₁ `1/N` fixed-order cut.

Archimedean step: T3 abs_sum_sub_integral_gaussPoly_le
-/

namespace MathlibExt

open Real Polynomial

/-- The half-decay constant of a polynomial. -/
noncomputable def gaussHalfConst (a : ℝ) (q : ℝ[X]) : ℝ :=
  ∑ i ∈ Finset.range (q.natDegree + 1), |q.coeff i| * gaussPowBound (a / 2) i

/-- The uniform constant of a polynomial. -/
noncomputable def gaussUnifConst (a : ℝ) (q : ℝ[X]) : ℝ :=
  ∑ i ∈ Finset.range (q.natDegree + 1), |q.coeff i| * gaussPowBound a i

theorem abs_sum_sub_integral_gaussPoly_le {a : ℝ} (ha : 0 < a) (p : ℝ[X]) (α : ℝ) (K : ℕ) :
    |(∑ j ∈ Finset.range (K + 1), gaussPoly a p (α + j)) - ∫ x in α..(α + K), gaussPoly a p x|
      ≤ (K : ℝ) * gaussUnifConst a (gaussDIter a p 4) / 720
        + (gaussHalfConst a p / 2 + gaussHalfConst a (gaussDIter a p 1) / 12)
          * (Real.exp (-a * α ^ 2 / 2) + Real.exp (-a * (α + K) ^ 2 / 2)) := by
  have hEM := abs_integral_sub_sum_gaussPoly_le ha p α K
  have e0 := abs_gaussPoly_le_half_decay ha p α
  have e1 := abs_gaussPoly_le_half_decay ha p (α + K)
  have f0 := abs_gaussPoly_le_half_decay ha (gaussDIter a p 1) α
  have f1 := abs_gaussPoly_le_half_decay ha (gaussDIter a p 1) (α + K)
  unfold gaussUnifConst gaussHalfConst
  set S := ∑ j ∈ Finset.range (K + 1), gaussPoly a p (α + j)
  set I := ∫ x in α..(α + K), gaussPoly a p x
  set A := gaussPoly a p α
  set B := gaussPoly a p (α + K)
  set A₁ := gaussPoly a (gaussDIter a p 1) α
  set B₁ := gaussPoly a (gaussDIter a p 1) (α + K)
  have hsplit : S - I = -(I - (S - (A + B) / 2 - (B₁ - A₁) / 12)) + (A + B) / 2
      + (B₁ - A₁) / 12 := by ring
  rw [hsplit]
  refine (abs_add_le _ _).trans ?_
  refine (add_le_add_right (abs_add_le _ _) _).trans ?_
  rw [abs_neg]
  have hAB : |(A + B) / 2| ≤ (|A| + |B|) / 2 := by
    rw [abs_div, abs_two]; gcongr; exact abs_add_le _ _
  have hAB₁ : |(B₁ - A₁) / 12| ≤ (|A₁| + |B₁|) / 12 := by
    rw [abs_div, abs_of_pos (by norm_num : (0:ℝ) < 12)]; gcongr
    rw [add_comm]; exact abs_sub _ _
  nlinarith [Real.exp_pos (-a * α ^ 2 / 2), Real.exp_pos (-a * (α + ↑K) ^ 2 / 2)]

end MathlibExt
