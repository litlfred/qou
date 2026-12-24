/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesPoles.AnShiftParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhCont_rel`

The poles of the continued series in its argument.

Archimedean step: T3 `qhCont_rel`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

/-- the difference equation of the continued series -/
theorem qhCont_rel {w : SeriesParam ι} (h : SeriesOK w) (h' : ArgOK w) : (1 - w.1) * qhCont w =
    ∑ s ∈ Finset.range (Fintype.card ι + 1), (prodPoly w.2.2.1).coeff s * (w.2.2.2⁻¹) ^ s -
      ∑ s ∈ Finset.range (Fintype.card ι), ((prodPoly w.2.2.1).coeff (s + 1) * (w.2.2.2⁻¹) ^ (s + 1) - w.1 * (prodPoly w.2.1).coeff (s + 1)) * qhCont (shiftParam w (s + 1)) := by
  obtain ⟨N, hN⟩ := exists_N h
  have h1 : (1 - w.1) ≠ 0 := sub_ne_zero.2 (by have := h' 0; rw [pow_zero, mul_one] at this; exact this.symm)
  have hN1 : ‖w.1‖ * ‖w.2.2.2‖ ^ (N + 1) < 1 := lt_of_le_of_lt (by
    rw [pow_succ, ← mul_assoc]; exact mul_le_of_le_one_right (by positivity) h.2.1.le) hN
  rw [qhCont_eq_contSeries h h' hN1, contSeries, contStep, mul_div_cancel₀ _ h1]
  congr 1
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [qhCont_eq_contSeries (shiftParam_ok h (s + 1)) (h'.sh (s + 1)) (norm_shiftParam s N h.2.1 hN1)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
