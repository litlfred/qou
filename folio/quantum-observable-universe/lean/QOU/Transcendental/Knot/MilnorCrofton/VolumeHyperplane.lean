import QOU.Transcendental.Knot.MilnorCrofton.VolumeBall1LtTop
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 13 of 30: `volume_hyperplane`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 volume_hyperplane
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- The volume of the part of the unit ball in a lune, as a real number. -/
noncomputable def luneVol (x y : V) : ℝ := (volume (ball1 ∩ lune x y)).toReal

/-- A hyperplane `⟪u, c⟫ = 0`, `c ≠ 0`, is null. -/
theorem volume_hyperplane {c : V} (hc : c ≠ 0) : volume {u : V | ⟪u, c⟫ = 0} = 0 := by
  have hs : {u : V | ⟪u, c⟫ = 0} = ((Submodule.span ℝ {c})ᗮ : Set V) := by
    ext u
    simp only [Set.mem_setOf_eq, SetLike.mem_coe, Submodule.mem_orthogonal_singleton_iff_inner_right,
      real_inner_comm u c]
  rw [hs]
  refine Measure.addHaar_submodule _ _ ?_
  intro htop
  have : c ∈ (Submodule.span ℝ {c})ᗮ := by rw [htop]; trivial
  rw [Submodule.mem_orthogonal_singleton_iff_inner_right, real_inner_self_eq_norm_sq] at this
  exact hc (norm_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp this))
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
