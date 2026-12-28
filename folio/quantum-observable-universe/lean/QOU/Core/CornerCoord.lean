import QOU.Core.WordPolygon

/-!
# The four corners of a crossing go along the edges of the polygon

* `cornerCoord`: the four corners of a crossing in space, in terms of the coordinates `c`, `d` of the first moving corner.
* `Word.cross_point`: if `τ c` and `τ d` are the linear functions of `pillowCoord_slideStrand`, then the four corners on the pillow with half width `τ` are on the
  edges of the polygon `crossVertex`, multiplied by `1/2`. This holds over every commutative ring.
-/

set_option autoImplicit false

variable {A : Type*} [CommRing A]

namespace QOU.Core.SimplexGluing

/-- The four corners in space, for the letter `true`. -/
def cornerCoord (c d : A) : Fin 4 → A × A × A := ![(1, 1, 0), (-1, 1, 0), (c, -d, 1 - d), (-c, -d, -(1 - d))]

end QOU.Core.SimplexGluing

namespace QOU.Core.OctahedralGluing.Word

open QOU.Core.SimplexGluing

/-- **The four corners go along the edges of the polygon.** -/
theorem cross_point {i : ℕ} (j : Fin 4) {k : ℕ} (hk : k < 4) {u τ c d : A} (hτ : τ = 4 * i + k + u)
    (m1 : τ * c = ![4 * (i : A) + u, (4 * i + 1) * (1 - u), -(u * (4 * i + 3)), -(4 * i + 3 + u)] ⟨k, hk⟩)
    (m2 : τ * d = ![4 * (i : A) + u, (4 * i + 1) * (1 - u) + u * (2 * i + 1), (1 - u) * (2 * i + 1) + u * (4 * i + 3), 4 * i + 3 + u] ⟨k, hk⟩) :
    2 * (τ * (cornerCoord c d j).1) = ((crossVertex i j k).1 : A) + u * (((crossVertex i j (k + 1)).1 : A) - (crossVertex i j k).1) ∧
    2 * (τ * (cornerCoord c d j).2.1) = ((crossVertex i j k).2.1 : A) + u * (((crossVertex i j (k + 1)).2.1 : A) - (crossVertex i j k).2.1) ∧
    2 * (τ * (cornerCoord c d j).2.2) = ((crossVertex i j k).2.2 : A) + u * (((crossVertex i j (k + 1)).2.2 : A) - (crossVertex i j k).2.2) := by
  have m3 : τ * (1 - d) = 4 * i + k + u - τ * d := by rw [← hτ]; ring
  have m4 : τ * (d - 1) = τ * d - (4 * i + k + u) := by rw [← hτ]; ring
  interval_cases k
  · replace m1 : τ * c = 4 * (i : A) + u := m1
    replace m2 : τ * d = 4 * (i : A) + u := m2
    fin_cases j <;> simp [cornerCoord, crossVertex, m1, m2, m3, m4] <;> (try rw [hτ]) <;> push_cast <;> first | ring1 | exact ⟨by ring1, by ring1⟩ | exact ⟨by ring1, by ring1, by ring1⟩
  · replace m1 : τ * c = (4 * (i : A) + 1) * (1 - u) := m1
    replace m2 : τ * d = (4 * (i : A) + 1) * (1 - u) + u * (2 * i + 1) := m2
    fin_cases j <;> simp [cornerCoord, crossVertex, m1, m2, m3, m4] <;> (try rw [hτ]) <;> push_cast <;> first | ring1 | exact ⟨by ring1, by ring1⟩ | exact ⟨by ring1, by ring1, by ring1⟩
  · replace m1 : τ * c = -(u * (4 * (i : A) + 3)) := m1
    replace m2 : τ * d = (1 - u) * (2 * (i : A) + 1) + u * (4 * i + 3) := m2
    fin_cases j <;> simp [cornerCoord, crossVertex, m1, m2, m3, m4] <;> (try rw [hτ]) <;> push_cast <;> first | ring1 | exact ⟨by ring1, by ring1⟩ | exact ⟨by ring1, by ring1, by ring1⟩
  · replace m1 : τ * c = -(4 * (i : A) + 3 + u) := m1
    replace m2 : τ * d = 4 * (i : A) + 3 + u := m2
    fin_cases j <;> simp [cornerCoord, crossVertex, m1, m2, m3, m4] <;> (try rw [hτ]) <;> push_cast <;> first | ring1 | exact ⟨by ring1, by ring1⟩ | exact ⟨by ring1, by ring1, by ring1⟩

end QOU.Core.OctahedralGluing.Word
