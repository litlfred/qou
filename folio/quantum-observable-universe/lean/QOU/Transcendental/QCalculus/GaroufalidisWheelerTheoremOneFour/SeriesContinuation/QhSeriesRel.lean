/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.NormShiftParamLt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhSeries_rel`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `qhSeries_rel`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

/-- The `q`-difference equation of the series. -/
theorem qhSeries_rel {w : SeriesParam ι} (h : SeriesOK w) (ht : ‖w.1‖ < 1) :
    ∑ s ∈ Finset.range (Fintype.card ι + 1), (prodPoly w.2.2.1).coeff s * (w.2.2.2⁻¹) ^ s * (qhSeries (shiftParam w s) - 1) =
      w.1 * ∑ s ∈ Finset.range (Fintype.card ι + 1), (prodPoly w.2.1).coeff s * qhSeries (shiftParam w s) := by
  have hq0 := h.1
  have hsum := fun s => qhSeries_summable (shiftParam_ok h s) (norm_shiftParam_lt h ht s)
  have e1 : ∀ s, HasSum (fun k => ∏ l ∈ Finset.range (k + 1), termFactor (shiftParam w s) l) (qhSeries (shiftParam w s) - 1) := fun s => by
    have := (hasSum_nat_add_iff' 1).2 (hsum s).hasSum
    simpa using! this
  have h1 := hasSum_sum (s := Finset.range (Fintype.card ι + 1)) fun s _ => (e1 s).mul_left ((prodPoly w.2.2.1).coeff s * w.2.2.2⁻¹ ^ s)
  have h2 := (hasSum_sum (s := Finset.range (Fintype.card ι + 1)) fun s _ => (hsum s).hasSum.mul_left ((prodPoly w.2.1).coeff s)).mul_left w.1
  refine h1.unique ?_
  convert h2 using 2 with k
  simp only [prod_termFactor_shiftParam]
  have hb : ∏ i, (1 - w.2.2.1 i * w.2.2.2 ^ k) ≠ 0 := Finset.prod_ne_zero_iff.2 fun i _ => sub_ne_zero.2 (h.2.2 i k).symm
  have e2 : ∀ s, (prodPoly w.2.2.1).coeff s * w.2.2.2⁻¹ ^ s * ((w.2.2.2 ^ (k + 1)) ^ s * ∏ l ∈ Finset.range (k + 1), termFactor w l) =
      (prodPoly w.2.2.1).coeff s * (w.2.2.2 ^ k) ^ s * ∏ l ∈ Finset.range (k + 1), termFactor w l := fun s => by
    rw [pow_succ, mul_pow, inv_pow]; field_simp
  have e3 : ∀ s, (prodPoly w.2.1).coeff s * ((w.2.2.2 ^ k) ^ s * ∏ l ∈ Finset.range k, termFactor w l) =
      (prodPoly w.2.1).coeff s * (w.2.2.2 ^ k) ^ s * ∏ l ∈ Finset.range k, termFactor w l := fun s => by ring
  rw [Finset.sum_congr rfl fun s _ => e2 s, Finset.sum_congr rfl fun s _ => e3 s, ← Finset.sum_mul, ← Finset.sum_mul, ← prodPoly_eval_sum, ← prodPoly_eval_sum]
  rw [Finset.prod_range_succ, termFactor, Finset.prod_div_distrib]
  rw [← mul_assoc, mul_comm _ (∏ l ∈ Finset.range k, termFactor w l), mul_assoc, mul_left_comm _ w.1, mul_div_cancel₀ _ hb]; ring
  rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
