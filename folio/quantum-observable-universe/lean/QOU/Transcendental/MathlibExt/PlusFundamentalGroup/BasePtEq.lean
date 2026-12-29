import QOU.MathlibExt.PlusFundamentalGroup.NerveArrowEdgeOf

/-!
# PlusFundamentalGroup: `basePt_eq`

* `liftEdge`: the simplex of the covering over an element `g`, with the labels `π g` and `1`.
* `baseVertex`: the base vertex of the covering.
* `basePt_eq`

Archimedean step: T3 `basePt_eq`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The simplex of the covering over an element `g`, with the labels `π g` and `1`. -/
noncomputable def liftEdge (g : P) : (nerveCover π) _⦋1⦌ :=
  ⟨⟨edgeOf g, fun i => π (nerveArrow (edgeOf g) (Fin.zero_le i)) * π g⟩, fun i j h => by
    refine Eq.trans ?_ (mul_assoc _ _ _)
    refine congrArg (· * π g) (Eq.trans ?_ (map_mul π _ _))
    exact congrArg π (nerveArrow_trans (edgeOf g) (Fin.zero_le i) h)⟩

variable (π) in
/-- The base vertex of the covering. -/
noncomputable def baseVertex : (nerveCover π) _⦋0⦌ :=
  (nerveCover.ofKer π).app _ ((nerveEquiv (C := SingleObj π.ker)).symm (SingleObj.star π.ker))

theorem basePt_eq : basePt a h = incl a h (vertex _ (baseVertex π)) :=
  congrArg (incl a h) (map_vertex (nerveCover.ofKer π) _)

end TopCat.coneCover
