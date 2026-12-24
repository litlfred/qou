import QOU.Transcendental.Knot.MilnorCrofton.NatMulVolumeLe
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 29 of 30: `two_pi_mul_le_totalCurv`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 two_pi_mul_le_totalCurv
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Crofton
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
variable {n : ℕ}

/-- **Milnor's total curvature bound** (Milnor 1950, Fáry 1949) for closed polygons:
if every generic height function has at least `μ` local maxima, the total curvature
is at least `2πμ`. -/
theorem two_pi_mul_le_totalCurv (p : Fin n → V) (he : ∀ i, edge p i ≠ 0) (μ : ℕ)
    (hμ : ∀ u, Generic p u → μ ≤ maxCount p u) :
    2 * π * μ ≤ totalCurv p := by
  set W := (volume (ball1 : Set V)).toReal
  have hW : 0 < W := ENNReal.toReal_pos (Metric.measure_ball_pos _ _ one_pos).ne'
    volume_ball1_lt_top.ne
  have hfin : ∀ i, volume (ball1 ∩ lune (edge p i) (edge p (finRotate n i))) ≠ ⊤ :=
    fun i => (measure_mono Set.inter_subset_left |>.trans_lt volume_ball1_lt_top).ne
  have h := ENNReal.toReal_mono (ENNReal.sum_ne_top.mpr fun i _ => hfin i)
    (nat_mul_volume_le p he μ hμ)
  rw [ENNReal.toReal_mul, ENNReal.toReal_sum fun i _ => hfin i, ENNReal.toReal_natCast] at h
  have hsum : ∑ i, (volume (ball1 ∩ lune (edge p i) (edge p (finRotate n i)))).toReal =
      totalCurv p / (2 * π) * W := by
    simp only [totalCurv, Finset.sum_div, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => luneVol_eq (he i) (he _)
  rw [hsum] at h
  have h' : (μ : ℝ) ≤ totalCurv p / (2 * π) := le_of_mul_le_mul_right h hW
  rw [le_div_iff₀ (by positivity)] at h'
  linarith
end Crofton
end QOU.Transcendental.Knot.MilnorCrofton
