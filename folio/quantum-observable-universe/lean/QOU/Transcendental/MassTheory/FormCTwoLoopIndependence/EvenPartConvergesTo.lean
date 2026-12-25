import QOU.Core.CutLimit
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.AbsPartialSubTsumLeGeometric
import QOU.Transcendental.MassTheory.BlochDefectExactJet.AbsEvenTermLe
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.OddPartNeg

/-!
# `FormCTwoLoopIndependence`: `evenPart_convergesTo`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`. The bar-invariant part of
the Bloch defect is a located cut for `|ħ| < π`, by the geometric rate `(ħ/π)²`. No `[Coev E]` is used.

Archimedean step: T2 evenPart_convergesTo
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Core.CutLimit QOU.Transcendental.GeometricSeriesLocatedCut
open QOU.Archimedean.BlochDefectExactJet

/-- **The bar-invariant part is a located cut** for `|ħ| < π`, by the geometric rate `(ħ/π)²`. -/
theorem evenPart_convergesTo {ħ : ℝ} (h : |ħ| < Real.pi) :
    ConvergesTo (fun n => (2 * ħ) ^ 2 / 2 * (Real.log (2 * ħ) - 3 / 2) +
        ∑ m ∈ Finset.range n, evenTerm (2 * ħ) m) (evenPart ħ) := by
  have hπ := Real.pi_pos
  set r := (2 * ħ / (2 * Real.pi)) ^ 2 with hr
  have hr0 : 0 ≤ r := sq_nonneg _
  have hr1 : r < 1 := by
    rw [hr, sq_lt_one_iff_abs_lt_one, mul_div_mul_left _ _ two_ne_zero, abs_div, abs_of_pos hπ]
    exact (div_lt_one hπ).mpr h
  have hb : ∀ m : ℕ, |evenTerm (2 * ħ) m| ≤ Real.pi ^ 2 * (2 * ħ) ^ 2 / 72 * r * r ^ m := fun m =>
    (abs_evenTerm_le (2 * ħ) m).trans_eq (by rw [← hr]; ring)
  refine convergesTo_of_geometric (C := Real.pi ^ 2 * (2 * ħ) ^ 2 / 72 * r / (1 - r)) (K₀ := 0)
    hr0 hr1 fun n _ => ?_
  have := abs_partial_sub_tsum_le_geometric hr0 hr1 hb n
  unfold evenPart
  rw [add_sub_add_left_eq_sub, Nat.sub_zero]
  exact this.trans_eq (by ring)

end QOU.Archimedean.FormCTwoLoopIndependence
