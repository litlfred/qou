import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.LiftEdgeZero

/-!
# PlusFundamentalGroup: `liftEdge_one`

* `liftEdge_one`

Archimedean step: T3 `liftEdge_one`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

theorem liftEdge_one (g : P) : (nerveCover π).δ 1 (liftEdge g) =
    (nerveCover.deck π (π g)⁻¹).asHom.app _ (baseVertex π) := vertex_ext <| by
  change π (nerveArrow (edgeOf g) (Fin.zero_le (0 : Fin 2))) * π g = 1 * (π g)⁻¹⁻¹
  have e : nerveArrow (edgeOf g) (Fin.zero_le (0 : Fin 2)) = 1 := (edgeOf g).map_id 0
  rw [e, map_one, inv_inv]

end TopCat.coneCover
