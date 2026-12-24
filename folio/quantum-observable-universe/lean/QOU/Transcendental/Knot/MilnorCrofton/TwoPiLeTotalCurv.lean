import QOU.Transcendental.Knot.MilnorCrofton.TwoPiMulLeTotalCurv
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 30 of 30: `two_pi_le_totalCurv`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 two_pi_le_totalCurv
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Crofton
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
variable {n : ℕ}

/-- Every closed polygon has `μ ≥ 1`, so the Crofton bound recovers Fenchel's `κ ≥ 2π`. -/
theorem two_pi_le_totalCurv (p : Fin n → V) (hn : 0 < n) (he : ∀ i, edge p i ≠ 0) :
    2 * π ≤ totalCurv p := by
  simpa using two_pi_mul_le_totalCurv p he 1 fun u hu => one_le_maxCount p hn hu

/-- Non-vacuity: the hypotheses are met by the doubled segment `0 → v → 0`. -/
example (v : V) (hv : v ≠ 0) : 2 * π ≤ totalCurv ![(0 : V), v] := by
  refine two_pi_le_totalCurv _ (by norm_num) fun i => ?_
  fin_cases i <;> simp [edge, finRotate_succ_apply, hv]

end Crofton

end QOU.Transcendental.Knot.MilnorCrofton
