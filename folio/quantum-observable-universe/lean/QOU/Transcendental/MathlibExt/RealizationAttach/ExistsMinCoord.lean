import QOU.Transcendental.MathlibExt.RealizationAttach.MinCoordLe

/-!
# RealizationAttach: `exists_minCoord`

* `exists_minCoord`

Archimedean step: T3 `exists_minCoord`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem exists_minCoord (t : simplex.{u} m) : ∃ i : Fin (m + 1), t.down.1 i = minCoord t := by
  obtain ⟨i, _, h⟩ := Finset.exists_mem_eq_inf' (Finset.univ_nonempty (α := Fin (m + 1)))
    fun i => t.down.1 i
  exact ⟨i, h.symm⟩

end SSet
