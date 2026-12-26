import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.BasePtEq

/-!
# PlusFundamentalGroup: `vertex_ext`

* `vertex_ext`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

theorem vertex_ext {x y : (nerveCover π) _⦋0⦌} (e : x.1.2 0 = y.1.2 0) : x = y :=
  Subtype.ext (Prod.ext (Subsingleton.elim (α := (groupHomology.N P) _⦋0⦌) _ _)
    (funext fun i => by
      obtain rfl : i = 0 := Fin.ext (Nat.lt_one_iff.1 i.2)
      exact e))

end TopCat.coneCover
