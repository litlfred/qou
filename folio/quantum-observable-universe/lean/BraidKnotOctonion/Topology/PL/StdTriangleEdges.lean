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

@[local simp] private lemma stdTriangle_next_zero (h : ℝ) : (stdTriangle h).next 0 = 1 := rfl
@[local simp] private lemma stdTriangle_next_one (h : ℝ) : (stdTriangle h).next 1 = 2 := rfl
@[local simp] private lemma stdTriangle_next_two (h : ℝ) : (stdTriangle h).next 2 = 0 := rfl
@[local simp] private lemma stdTriangle_mk_one (h : ℝ) (hh : 1 < (stdTriangle h).n + 1) :
    (⟨1, hh⟩ : Fin ((stdTriangle h).n + 1)) = 1 := rfl
@[local simp] private lemma stdTriangle_mk_two (h : ℝ) (hh : 2 < (stdTriangle h).n + 1) :
    (⟨2, hh⟩ : Fin ((stdTriangle h).n + 1)) = 2 := rfl
@[local simp] private lemma stdTriangle_mk_two' (h : ℝ) (hh : 1 + 1 < (stdTriangle h).n + 1) :
    (⟨1 + 1, hh⟩ : Fin ((stdTriangle h).n + 1)) = 2 := rfl
@[local simp] private lemma stdTriangle_mk_last (h : ℝ) (hh : (stdTriangle h).n < (stdTriangle h).n + 1) :
    (⟨(stdTriangle h).n, hh⟩ : Fin ((stdTriangle h).n + 1)) = 2 := rfl
@[local simp] private lemma stdTriangle_next_mk_two (h : ℝ) (hh : 2 < (stdTriangle h).n + 1) :
    (stdTriangle h).next ⟨2, hh⟩ = 0 := rfl
@[local simp] private lemma stdTriangle_next_mk_one (h : ℝ) (hh : 1 < (stdTriangle h).n + 1) :
    (stdTriangle h).next ⟨1, hh⟩ = 2 := rfl
@[local simp] private lemma stdTriangle_next_mk_zero (h : ℝ) (hh : 0 < (stdTriangle h).n + 1) :
    (stdTriangle h).next ⟨0, hh⟩ = 1 := rfl
private lemma stdTriangle_v (h : ℝ) :
    (stdTriangle h).v = ![![0, 0, h], ![1, 0, h], ![0, 1, h]] := rfl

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
    have hi3 : i = 0 ∨ i = 1 ∨ i = 2 := by fin_cases i <;> simp [Fin.ext_iff] <;> decide
    rcases hi3 with rfl | rfl | rfl <;> simp [stdTriangle_v] at a0 a1 a2
    · exact ⟨a2, ⟨by linarith, by linarith, by linarith⟩, Or.inr (Or.inl (by linarith))⟩
    · exact ⟨a2, ⟨by linarith, by linarith, by linarith⟩, Or.inr (Or.inr (by linarith))⟩
    · exact ⟨a2, ⟨by linarith, by linarith, by linarith⟩, Or.inl (by linarith)⟩
  · rintro ⟨h2, ⟨a, b, c⟩, h⟩
    rcases h with h | h | h
    · refine ⟨2, ?_⟩
      rw [Polygon.edge, segment_eq_image]
      refine ⟨1 - x 1, ⟨by linarith, by linarith⟩, ?_⟩
      funext i; fin_cases i <;> simp [stdTriangle_v, Fin.reduceFinMk, h, h2]
    · refine ⟨0, ?_⟩
      rw [Polygon.edge, segment_eq_image]
      refine ⟨x 0, ⟨by linarith, by linarith⟩, ?_⟩
      funext i; fin_cases i <;> simp [stdTriangle_v, Fin.reduceFinMk, h, h2]
    · refine ⟨1, ?_⟩
      rw [Polygon.edge, segment_eq_image]
      refine ⟨x 1, ⟨by linarith, by linarith⟩, ?_⟩
      funext i; fin_cases i <;> simp [stdTriangle_v, Fin.reduceFinMk, h2] <;> linarith

end MathlibExt.SphereChart
