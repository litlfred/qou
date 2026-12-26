import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.VertTupleZero

/-!
# ConeCoverSimplyConnected: `vert_tuple_one`

* `vert_tuple_one`

Archimedean step: T3 `vert_tuple_one`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

theorem vert_tuple_one {d e : P} {v : (nerveCover π) _⦋0⦌} (he : π e = v.1.2 0) :
    vert (tuple π ![d, e]) 1 = v := vertex_ext he

end TopCat.coneCover
