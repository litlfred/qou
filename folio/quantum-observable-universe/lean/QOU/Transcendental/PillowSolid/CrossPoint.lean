import QOU.Core.WordPolygon
import QOU.Transcendental.PillowSolid.CornerCoord

/-!
# The four corners of a crossing go along the edges of the polygon

* `Word.cross_point`: if the coordinates `c`, `d` of the moving corner are the ones of `slide_values`, then the four corners on the pillow with half width `τ` are on
  the edges of the polygon `crossVertex`, multiplied by `1/2`.

Archimedean step: T3 `Word.cross_point`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing.Word

open QOU.Core.SimplexGluing

/-- **The four corners go along the edges of the polygon.** -/
theorem cross_point {i : ℕ} (j : Fin 4) {k : ℕ} (hk : k < 4) {u τ c d : ℝ} (hτ : τ = 4 * i + k + u)
    (m1 : τ * c = ![4 * (i : ℝ) + u, (4 * i + 1) * (1 - u), -(u * (4 * i + 3)), -(4 * i + 3 + u)] ⟨k, hk⟩)
    (m2 : τ * d = ![4 * (i : ℝ) + u, (4 * i + 1) * (1 - u) + u * (2 * i + 1), (1 - u) * (2 * i + 1) + u * (4 * i + 3), 4 * i + 3 + u] ⟨k, hk⟩) :
    2 * (τ * (cornerCoord c d j).1) = ((crossVertex i j k).1 : ℝ) + u * (((crossVertex i j (k + 1)).1 : ℝ) - (crossVertex i j k).1) ∧
    2 * (τ * (cornerCoord c d j).2.1) = ((crossVertex i j k).2.1 : ℝ) + u * (((crossVertex i j (k + 1)).2.1 : ℝ) - (crossVertex i j k).2.1) ∧
    2 * (τ * (cornerCoord c d j).2.2) = ((crossVertex i j k).2.2 : ℝ) + u * (((crossVertex i j (k + 1)).2.2 : ℝ) - (crossVertex i j k).2.2) := by
  have m3 : τ * (1 - d) = 4 * i + k + u - τ * d := by rw [← hτ]; ring
  have m4 : τ * (d - 1) = τ * d - (4 * i + k + u) := by rw [← hτ]; ring
  interval_cases k
  · replace m1 : τ * c = 4 * (i : ℝ) + u := m1
    replace m2 : τ * d = 4 * (i : ℝ) + u := m2
    fin_cases j <;> simp [cornerCoord, crossVertex, m1, m2, m3, m4] <;> (try rw [hτ]) <;> push_cast <;> first | ring1 | exact ⟨by ring1, by ring1⟩ | exact ⟨by ring1, by ring1, by ring1⟩
  · replace m1 : τ * c = (4 * (i : ℝ) + 1) * (1 - u) := m1
    replace m2 : τ * d = (4 * (i : ℝ) + 1) * (1 - u) + u * (2 * i + 1) := m2
    fin_cases j <;> simp [cornerCoord, crossVertex, m1, m2, m3, m4] <;> (try rw [hτ]) <;> push_cast <;> first | ring1 | exact ⟨by ring1, by ring1⟩ | exact ⟨by ring1, by ring1, by ring1⟩
  · replace m1 : τ * c = -(u * (4 * (i : ℝ) + 3)) := m1
    replace m2 : τ * d = (1 - u) * (2 * (i : ℝ) + 1) + u * (4 * i + 3) := m2
    fin_cases j <;> simp [cornerCoord, crossVertex, m1, m2, m3, m4] <;> (try rw [hτ]) <;> push_cast <;> first | ring1 | exact ⟨by ring1, by ring1⟩ | exact ⟨by ring1, by ring1, by ring1⟩
  · replace m1 : τ * c = -(4 * (i : ℝ) + 3 + u) := m1
    replace m2 : τ * d = 4 * (i : ℝ) + 3 + u := m2
    fin_cases j <;> simp [cornerCoord, crossVertex, m1, m2, m3, m4] <;> (try rw [hτ]) <;> push_cast <;> first | ring1 | exact ⟨by ring1, by ring1⟩ | exact ⟨by ring1, by ring1, by ring1⟩

end QOU.Core.OctahedralGluing.Word
