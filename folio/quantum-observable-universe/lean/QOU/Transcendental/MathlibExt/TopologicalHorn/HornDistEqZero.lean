import QOU.Transcendental.MathlibExt.TopologicalHorn.ExistsHornDist

/-!
# TopologicalHorn: `hornDist_eq_zero`

* `hornDist_eq_zero`

Archimedean step: T3 `hornDist_eq_zero`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem hornDist_eq_zero {z : simplex.{u} (n + 1)} {i : Fin (n + 2)} (hi : i ≠ k)
    (h : z.down.1 i = 0) : hornDist k z = 0 := by
  obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hi
  exact le_antisymm (NNReal.coe_le_coe.mp ((hornDist_le k z j).trans h.le)) bot_le

end TopCat
