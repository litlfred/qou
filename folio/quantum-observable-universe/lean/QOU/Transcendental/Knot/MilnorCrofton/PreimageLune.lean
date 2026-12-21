import QOU.Transcendental.Knot.MilnorCrofton.IsOpenLune
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 5 of 30: `preimage_lune`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 preimage_lune
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- A linear isometry carries lunes to lunes. -/
theorem preimage_lune (f : V ≃ₗᵢ[ℝ] V) (x y : V) :
    f ⁻¹' lune x y = lune (f.symm x) (f.symm y) := by
  ext u
  simp only [lune, Set.mem_preimage, Set.mem_setOf_eq]
  have hx : ⟪f u, x⟫ = ⟪u, f.symm x⟫ := by
    conv_lhs => rw [← f.apply_symm_apply x]
    exact f.inner_map_map u (f.symm x)
  have hy : ⟪f u, y⟫ = ⟪u, f.symm y⟫ := by
    conv_lhs => rw [← f.apply_symm_apply y]
    exact f.inner_map_map u (f.symm y)
  rw [hx, hy]
end QOU.Transcendental.Knot.MilnorCrofton
