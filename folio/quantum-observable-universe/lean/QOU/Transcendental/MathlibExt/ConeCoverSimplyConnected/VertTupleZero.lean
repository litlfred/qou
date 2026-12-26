import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.EdgeClassNull

/-!
# ConeCoverSimplyConnected: `vert_tuple_zero`

* `vert_tuple_zero`

Archimedean step: T3 `vert_tuple_zero`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

theorem vert_tuple_zero {d e : P} {v : (nerveCover π) _⦋0⦌} (hd : π d = v.1.2 0) :
    vert (tuple π ![d, e]) 0 = v := vertex_ext hd

end TopCat.coneCover
