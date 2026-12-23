import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.IndexMap

/-!
# ConeCoverSimplyConnected: `exists_incl`

* `exists_incl`

Archimedean step: T3 `exists_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

namespace copies

variable {Q : Type u} {K L : SSet.{u}}

theorem exists_incl (p : toTop.obj (copies Q K)) :
    ∃ y, toTop.map (incl (index Q K p) K) y = p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  rw [index_pointOf]
  exact ⟨pointOf x.2 t, toTop_map_pointOf _ _ t⟩

end copies

end SSet
