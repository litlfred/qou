import QOU.MathlibExt.PlusFundamentalGroup.VertexExt

/-!
# PlusFundamentalGroup: `liftEdge_zero`

* `liftEdge_zero`

Archimedean step: T3 `liftEdge_zero`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

theorem liftEdge_zero (g : P) : (nerveCover π).δ 0 (liftEdge g) = baseVertex π := vertex_ext <| by
  change π (nerveArrow (edgeOf g) (Fin.zero_le (1 : Fin 2))) * π g = 1
  rw [nerveArrow_edgeOf, map_inv, inv_mul_cancel]

end TopCat.coneCover
