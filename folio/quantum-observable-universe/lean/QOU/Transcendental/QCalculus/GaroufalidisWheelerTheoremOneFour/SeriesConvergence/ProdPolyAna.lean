/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesConvergence.QhSeriesAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prodPoly_ana`

Convergence of the `q`-hypergeometric series.

Archimedean step: T3 `prodPoly_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem prodPoly_ana {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {b : E → ι → ℂ} {x : E}
    (hb : ∀ i, MultiAnalytic (fun p => b p i) x) (s : ℕ) : MultiAnalytic (fun p => (prodPoly (b p)).coeff s) x := by
  unfold prodPoly
  suffices h : ∀ (S : Finset ι) (s : ℕ), MultiAnalytic (fun p => (∏ i ∈ S, (1 - Polynomial.C (b p i) * Polynomial.X)).coeff s) x from h _ s
  intro S
  induction S using Finset.cons_induction with
  | empty => intro s; simp only [Finset.prod_empty]; exact MultiAnalytic.const _
  | cons a S ha ih =>
    intro s
    simp only [Finset.prod_cons, sub_mul, one_mul, Polynomial.coeff_sub, mul_assoc, Polynomial.coeff_C_mul]
    refine (ih s).sub ((hb a).mul ?_)
    cases s with
    | zero => simp only [Polynomial.coeff_X_mul_zero]; exact MultiAnalytic.const _
    | succ s => simp only [Polynomial.coeff_X_mul]; exact ih s

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
