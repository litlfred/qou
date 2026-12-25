import QOU.Transcendental.Knot.MilnorCrofton.LuneVolSelf
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 23 of 30: `two_mul_luneVol_neg`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 two_mul_luneVol_neg
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- The half-ball `⟪u, x⟫ > 0` has half the volume of the ball. -/
theorem two_mul_luneVol_neg {x : V} (hx : x ≠ 0) :
    2 * luneVol x (-x) = (volume (ball1 : Set V)).toReal := by
  rw [luneVol, lune_neg]
  set P : Set V := ball1 ∩ {u | 0 < ⟪u, x⟫}
  set N : Set V := ball1 ∩ {u | ⟪u, x⟫ < 0}
  have hPN : volume N = volume P := by
    have hmp : MeasurePreserving (LinearIsometryEquiv.neg ℝ : V ≃ₗᵢ[ℝ] V) volume volume :=
      LinearIsometryEquiv.measurePreserving _
    have hmP : MeasurableSet P := measurableSet_ball.inter (isOpen_pos x).measurableSet
    have h := hmp.measure_preimage hmP.nullMeasurableSet
    have hpre : (LinearIsometryEquiv.neg ℝ : V ≃ₗᵢ[ℝ] V) ⁻¹' P = N := by
      ext u
      simp [P, N, inner_neg_left, Metric.mem_ball, dist_zero_right]
    rw [hpre] at h; exact h
  have hdisj : Disjoint P N := by
    rw [Set.disjoint_left]; rintro u ⟨_, hu⟩ ⟨_, hu'⟩
    simp only [Set.mem_setOf_eq] at hu hu'
    linarith
  have hmN : MeasurableSet N :=
    measurableSet_ball.inter (isOpen_neg' x).measurableSet
  have hball : volume (ball1 : Set V) = volume P + volume N := by
    rw [← measure_union hdisj hmN]
    refine le_antisymm ?_ (measure_mono (Set.union_subset Set.inter_subset_left
      Set.inter_subset_left))
    calc volume (ball1 : Set V) ≤ volume ((P ∪ N) ∪ {u | ⟪u, x⟫ = 0}) := by
          refine measure_mono ?_
          intro u hu
          rcases lt_trichotomy ⟪u, x⟫ 0 with h | h | h
          · exact Or.inl (Or.inr ⟨hu, h⟩)
          · exact Or.inr h
          · exact Or.inl (Or.inl ⟨hu, h⟩)
      _ ≤ volume (P ∪ N) + volume {u : V | ⟪u, x⟫ = 0} := measure_union_le _ _
      _ = volume (P ∪ N) := by rw [volume_hyperplane hx, add_zero]
  have hfP : volume P ≠ ⊤ :=
    (measure_mono Set.inter_subset_left |>.trans_lt volume_ball1_lt_top).ne
  rw [hball, hPN, ENNReal.toReal_add hfP hfP]; ring
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
