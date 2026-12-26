import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Data.Complex.Basic

set_option autoImplicit false

/-!
# The edges of the standard triangle in the complex plane

The points of the triangle `(0,0,0), (1,0,0), (0,1,0)`, the polygonal unknot, are the points of the plane `x₂ = 0` on the
edges of the solid triangle with the vertices `0`, `1` and `i` (`mem_carrier_stdTriangle`).
-/

open Set QOU.MathlibExt.PL

namespace MathlibExt.SphereChart

/-- The solid triangle with the vertices `0`, `1` and `i`. -/
def solidTriangle : Set ℂ := {z | 0 ≤ z.re ∧ 0 ≤ z.im ∧ z.re + z.im ≤ 1}

/-- The three edges of the triangle with the vertices `0`, `1` and `i`. -/
def triangleEdges : Set ℂ := {z | z ∈ solidTriangle ∧ (z.re = 0 ∨ z.im = 0 ∨ z.re + z.im = 1)}

/-- The points of the triangle `(0,0,0), (1,0,0), (0,1,0)`. -/
theorem mem_carrier_stdTriangle (x : Fin 3 → ℝ) :
    x ∈ (stdTriangle 0).carrier ↔ x 2 = 0 ∧ (⟨x 0, x 1⟩ : ℂ) ∈ triangleEdges := by
  simp only [triangleEdges, mem_setOf_eq, solidTriangle, Polygon.carrier, mem_iUnion]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨t, h0, h1, h⟩ := mem_segment_coord hi
    have a0 := h 0; have a1 := h 1; have a2 := h 2
    fin_cases i <;> simp [stdTriangle, Polygon.next] at a0 a1 a2
    · exact ⟨a2, ⟨by linarith, by linarith, by linarith⟩, Or.inr (Or.inl (by linarith))⟩
    · exact ⟨a2, ⟨by linarith, by linarith, by linarith⟩, Or.inr (Or.inr (by linarith))⟩
    · exact ⟨a2, ⟨by linarith, by linarith, by linarith⟩, Or.inl (by linarith)⟩
  · rintro ⟨h2, ⟨a, b, c⟩, h⟩
    rcases h with h | h | h
    · refine ⟨2, ?_⟩
      rw [Polygon.edge, segment_eq_image]
      refine ⟨1 - x 1, ⟨by linarith, by linarith⟩, ?_⟩
      funext i; fin_cases i <;> simp [stdTriangle, Polygon.next, h, h2]
    · refine ⟨0, ?_⟩
      rw [Polygon.edge, segment_eq_image]
      refine ⟨x 0, ⟨by linarith, by linarith⟩, ?_⟩
      funext i; fin_cases i <;> simp [stdTriangle, Polygon.next, h, h2]
    · refine ⟨1, ?_⟩
      rw [Polygon.edge, segment_eq_image]
      refine ⟨x 1, ⟨by linarith, by linarith⟩, ?_⟩
      funext i; fin_cases i <;> simp [stdTriangle, Polygon.next, h2] <;> linarith

end MathlibExt.SphereChart
