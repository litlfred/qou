import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.IndexPointOf

/-!
# ConeCoverSimplyConnected: `index_map`

* `index_map`

Archimedean step: T3 `index_map`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

namespace copies

variable {Q : Type u} {K L : SSet.{u}}

theorem index_map (f : K ⟶ L) (p : toTop.obj (copies Q K)) :
    index Q L (toTop.map (copies.map Q f) p) = index Q K p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  rw [toTop_map_pointOf, index_pointOf, index_pointOf]; rfl

end copies

end SSet
