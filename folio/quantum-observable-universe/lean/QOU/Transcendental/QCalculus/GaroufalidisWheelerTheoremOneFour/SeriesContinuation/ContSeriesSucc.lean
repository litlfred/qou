/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.NormShiftParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contSeries_succ`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `contSeries_succ`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem contSeries_succ (N : ℕ) : ∀ {w : SeriesParam ι}, SeriesOK w → ArgOK w → ‖w.1‖ * ‖w.2.2.2‖ ^ N < 1 → contSeries (N + 1) w = contSeries N w := by
  induction N with
  | zero =>
    intro w h h' ht
    rw [pow_zero, mul_one] at ht
    have h1 : 1 - w.1 ≠ 0 := sub_ne_zero.2 fun h2 => h' 0 (by rw [pow_zero, mul_one, ← h2])
    have := qhSeries_rel h ht
    simp only [mul_sub, Finset.sum_sub_distrib, mul_one] at this
    rw [sub_eq_iff_eq_add, Finset.sum_range_succ' (fun s => (prodPoly w.2.2.1).coeff s * (w.2.2.2⁻¹) ^ s * qhSeries (shiftParam w s)),
      Finset.sum_range_succ' (fun s => (prodPoly w.2.1).coeff s * qhSeries (shiftParam w s)), prodPoly_zero, prodPoly_zero,
      show shiftParam w 0 = w by simp [shiftParam]] at this
    simp only [contSeries, contStep]
    rw [div_eq_iff h1]
    simp only [sub_mul, Finset.sum_sub_distrib]
    have e1 : ∑ s ∈ Finset.range (Fintype.card ι), w.1 * (prodPoly w.2.1).coeff (s + 1) * qhSeries (shiftParam w (s + 1)) =
      w.1 * ∑ s ∈ Finset.range (Fintype.card ι), (prodPoly w.2.1).coeff (s + 1) * qhSeries (shiftParam w (s + 1)) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
    rw [e1]
    linear_combination -this
  | succ N ih =>
    intro w h h' ht
    rw [show contSeries (N + 1 + 1) w = contStep (contSeries (N + 1)) w from rfl, show contSeries (N + 1) w = contStep (contSeries N) w from rfl]
    unfold contStep
    congr 2
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [ih (shiftParam_ok h (s + 1)) (h'.sh (s + 1)) (norm_shiftParam s N h.2.1 ht)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
