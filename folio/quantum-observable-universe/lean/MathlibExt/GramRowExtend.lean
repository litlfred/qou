import MathlibExt.StarGramSchmidtTriangular

/-!
# The Gram–Schmidt recursion for a finite array of products

A function on `Fin N × Fin N` is extended by zero.  At the products of an orthonormal frame the
recursion returns the same products.

* `GramCoordinates.gramRow_extend_one`: the value at an orthonormal frame.
-/

namespace MathlibExt.GramCoordinates

open StarDot

variable {A : Type*} [CommRing A] {N : ℕ}

/-- The extension of a function on `Fin N × Fin N` by zero. -/
def extend (z : Fin N → Fin N → A) (k l : ℕ) : A :=
  if h : k < N ∧ l < N then z ⟨k, h.1⟩ ⟨l, h.2⟩ else 0

theorem gramRow_extend_one [StarRing A] {i j : ℕ} (hi : i < N) (hj : j < N) :
    gramRow (extend fun k l : Fin N => if k = l then (1 : A) else 0) i j =
      if i = j then 1 else 0 := by
  rw [← gramRow_one (A := A) i j]
  refine gramRow_congr (N := N) (fun k hk l hl => ?_) hi hj
  rw [extend, dif_pos ⟨hk, hl⟩]
  simp only [Fin.ext_iff]

end MathlibExt.GramCoordinates
