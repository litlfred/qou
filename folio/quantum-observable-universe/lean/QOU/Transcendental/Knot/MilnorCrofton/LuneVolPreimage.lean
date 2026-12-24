import QOU.Transcendental.Knot.MilnorCrofton
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 21 of 30: `luneVol_preimage`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 luneVol_preimage
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

theorem luneVol_preimage (f : V ≃ₗᵢ[ℝ] V) (x y : V) :
    luneVol (f.symm x) (f.symm y) = luneVol x y := by
  have h := (f.measurePreserving).measure_preimage (s := ball1 ∩ lune x y)
    (measurableSet_ball.inter (isOpen_lune x y).measurableSet).nullMeasurableSet
  rw [Set.preimage_inter, preimage_ball1, preimage_lune] at h
  unfold luneVol
  rw [h]
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
