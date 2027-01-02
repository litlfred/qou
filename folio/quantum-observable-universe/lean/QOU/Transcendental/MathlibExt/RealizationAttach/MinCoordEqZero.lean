import QOU.Transcendental.MathlibExt.RealizationAttach.ContinuousMinCoord

/-!
# RealizationAttach: `minCoord_eq_zero`

* `minCoord_eq_zero`

Archimedean step: T3 `minCoord_eq_zero`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem minCoord_eq_zero {t : simplex.{u} m} (h : ¬Interior t) : minCoord t = 0 := by
  simp only [Interior, not_forall, not_not] at h
  obtain ⟨i, hi⟩ := h
  exact le_antisymm (hi ▸ minCoord_le t i) (Finset.le_inf' _ _ fun j _ => t.down.2 j)

end SSet
