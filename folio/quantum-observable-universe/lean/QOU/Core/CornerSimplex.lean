import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Group.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# The corner simplex and the faces of a tetrahedron

The simplex `{x : xⱼ ≥ 0, Σ xⱼ ≤ 1}` over a linearly ordered commutative ring, its segments in the direction of one coordinate, and the four
faces of the simplex of dimension three.
-/

set_option autoImplicit false

namespace QOU.Core.CornerSimplex

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The simplex `{x : xⱼ ≥ 0, Σ xⱼ ≤ 1}`. -/
def corner (R : Type*) [CommRing R] [LinearOrder R] (n : ℕ) : Set (Fin n → R) := {x | (∀ j, 0 ≤ x j) ∧ ∑ j, x j ≤ 1}

/-- The simplex meets the line in the direction `i` over a point `r` of the simplex of one dimension less in the segment `[0, 1 - Σ rⱼ]`. -/
theorem insertNth_mem_corner {n : ℕ} (i : Fin (n + 1)) (t : R) (r : Fin n → R) :
    i.insertNth t r ∈ corner R (n + 1) ↔ r ∈ corner R n ∧ 0 ≤ t ∧ t ≤ 1 - ∑ j, r j := by
  simp only [corner, Set.mem_setOf_eq, Fin.forall_iff_succAbove i, Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove, Fin.sum_univ_succAbove _ i]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨⟨h2, by linarith⟩, h1, by linarith⟩
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    exact ⟨⟨h3, h1⟩, by linarith⟩

/-- The faces of the tetrahedron, with the vertices in their order. The face `i` does not contain the vertex `i`. -/
def face : Fin 4 → (Fin 2 → R) → Fin 3 → R :=
  ![fun r => ![1 - r 0 - r 1, r 0, r 1], fun r => ![0, r 0, r 1], fun r => ![r 0, 0, r 1], fun r => ![r 0, r 1, 0]]

/-- The two edge vectors of a face. -/
def faceEdge : Fin 4 → Fin 2 → Fin 3 → R :=
  ![![Pi.single 1 1 - Pi.single 0 1, Pi.single 2 1 - Pi.single 0 1], ![Pi.single 1 1, Pi.single 2 1], ![Pi.single 0 1, Pi.single 2 1],
    ![Pi.single 0 1, Pi.single 1 1]]

/-- A face maps the triangle to the tetrahedron. -/
theorem face_mem (i : Fin 4) {r : Fin 2 → R} (hr : r ∈ corner R 2) : face i r ∈ corner R 3 := by
  have h0 := hr.1 0
  have h1 := hr.1 1
  have h2 := hr.2
  rw [Fin.sum_univ_two] at h2
  have key : ∀ a b c : R, 0 ≤ a → 0 ≤ b → 0 ≤ c → a + b + c ≤ 1 → ![a, b, c] ∈ corner R 3 := fun a b c ha hb hc h =>
    ⟨fun j => by fin_cases j <;> assumption, by rw [Fin.sum_univ_three]; exact h⟩
  fin_cases i
  · exact key _ _ _ (by linarith) h0 h1 (by linarith)
  · exact key _ _ _ le_rfl h0 h1 (by linarith)
  · exact key _ _ _ h0 le_rfl h1 (by linarith)
  · exact key _ _ _ h0 h1 le_rfl (by linarith)

end QOU.Core.CornerSimplex
