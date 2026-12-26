import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.ProjIncl

/-!
# PlusFundamentalGroup: `proj_liftPath`

* `liftPath`: the path in the covering from the base point to its translate by `(π g)⁻¹`.
* `proj_liftPath`

Archimedean step: T3 `proj_liftPath`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The path in the covering from the base point to its translate by `(π g)⁻¹`. -/
noncomputable def liftPath (g : P) :
    letI := deckAction a h
    Path (basePt a h) ((π g)⁻¹ • basePt a h) :=
  letI := deckAction a h
  ((edgePath (liftEdge g) (liftEdge_zero g) (liftEdge_one g)).map (incl a h).hom.continuous).cast
    (basePt_eq a h) <| by
      change act (deck a h (π g)⁻¹) (basePt a h) = _
      rw [basePt_eq, act_deck_incl, map_vertex]

theorem proj_liftPath (g : P) (s : unitInterval) : proj a h (liftPath a h g s) =
    mappingCone.incl (classifyingSpace.map a) (pointOf (edgeOf g) (segPoint s)) :=
  (proj_incl a h _).trans (congrArg _ (toTop_map_pointOf _ _ _))

end TopCat.coneCover
