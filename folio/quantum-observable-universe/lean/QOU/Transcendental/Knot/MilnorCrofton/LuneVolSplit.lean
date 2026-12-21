import QOU.Transcendental.Knot.MilnorCrofton.VolumeHyperplane
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 14 of 30: `luneVol_split`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 luneVol_split
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- Splitting a lune along an intermediate direction: if every `u` of `lune x z` off the
hyperplane of `y` lies in `lune x y ∪ lune y z`, and both of those lie in `lune x z`, the
volumes add. -/
theorem luneVol_split {x y z : V} (hy : y ≠ 0)
    (h1 : lune x y ⊆ lune x z) (h2 : lune y z ⊆ lune x z) :
    luneVol x z = luneVol x y + luneVol y z := by
  have hdisj : Disjoint (ball1 ∩ lune x y) (ball1 ∩ lune y z : Set V) := by
    rw [Set.disjoint_left]
    rintro u ⟨_, _, hu⟩ ⟨_, hu', _⟩
    exact absurd hu' (not_lt.mpr hu.le)
  have hm2 : MeasurableSet (ball1 ∩ lune y z : Set V) :=
    measurableSet_ball.inter (isOpen_lune y z).measurableSet
  have hU : volume (ball1 ∩ lune x y ∪ ball1 ∩ lune y z : Set V)
      = volume (ball1 ∩ lune x y : Set V) + volume (ball1 ∩ lune y z : Set V) :=
    measure_union hdisj hm2
  have hsub : (ball1 ∩ lune x z : Set V)
      ⊆ (ball1 ∩ lune x y ∪ ball1 ∩ lune y z) ∪ {u | ⟪u, y⟫ = 0} := by
    rintro u ⟨hb, hx, hz⟩
    rcases lt_trichotomy ⟪u, y⟫ 0 with h | h | h
    · exact Or.inl (Or.inl ⟨hb, hx, h⟩)
    · exact Or.inr h
    · exact Or.inl (Or.inr ⟨hb, h, hz⟩)
  have hsup : (ball1 ∩ lune x y ∪ ball1 ∩ lune y z : Set V) ⊆ ball1 ∩ lune x z := by
    rintro u (⟨hb, hu⟩ | ⟨hb, hu⟩)
    · exact ⟨hb, h1 hu⟩
    · exact ⟨hb, h2 hu⟩
  have heq : volume (ball1 ∩ lune x z : Set V)
      = volume (ball1 ∩ lune x y ∪ ball1 ∩ lune y z : Set V) := by
    refine le_antisymm ?_ (measure_mono hsup)
    calc volume (ball1 ∩ lune x z : Set V)
        ≤ volume ((ball1 ∩ lune x y ∪ ball1 ∩ lune y z) ∪ {u | ⟪u, y⟫ = 0}) := measure_mono hsub
      _ ≤ volume (ball1 ∩ lune x y ∪ ball1 ∩ lune y z) + volume {u : V | ⟪u, y⟫ = 0} :=
          measure_union_le _ _
      _ = volume (ball1 ∩ lune x y ∪ ball1 ∩ lune y z) := by
          rw [volume_hyperplane hy, add_zero]
  have hf1 : volume (ball1 ∩ lune x y : Set V) ≠ ⊤ :=
    (measure_mono Set.inter_subset_left |>.trans_lt volume_ball1_lt_top).ne
  have hf2 : volume (ball1 ∩ lune y z : Set V) ≠ ⊤ :=
    (measure_mono Set.inter_subset_left |>.trans_lt volume_ball1_lt_top).ne
  unfold luneVol
  rw [heq, hU, ENNReal.toReal_add hf1 hf2]
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
