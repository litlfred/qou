import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.PiOneEquivApply

/-!
# PlusFundamentalGroup: `piOneEquiv_classOf`

* `piOneEquiv`: **The fundamental group of `BP⁺`** is the quotient of `P` by its largest perfect
  subgroup.
* `loopOf`: the loop in `BP⁺` of an element of `P`.
* `classOf`: the class in the fundamental group of `BP⁺` of an element of `P`.
* `piOneEquiv_classOf`: the isomorphism takes the class of `g` to the coset of `g`.

Archimedean step: T3 `piOneEquiv_classOf`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace plusSpace

open TopCat

/-- **The fundamental group of `BP⁺`** is the quotient of `P` by its largest perfect subgroup. -/
noncomputable def piOneEquiv (P : Type u) [Group P] :
    HomotopyGroup.Pi 1 (plusSpace P) (pt P) ≃* P ⧸ (AcyclicCover.proj P).range :=
  (piIso 0 (plusSpace P) (pt P)).trans <|
    (kanIso (Iso.refl (plusSpace P)) (coneCover.proj_basePt _ (AcyclicCover.mk_proj P)) 0).symm.trans
      (coneCover.piOneEquiv (AcyclicCover.proj P) (AcyclicCover.mk_proj P)).symm

/-- The loop in `BP⁺` of an element of `P`. -/
noncomputable def loopOf {P : Type u} [Group P] (g : P) : Path (pt P) (pt P) :=
  ((edgePath (coneCover.edgeOf g) rfl rfl).map (incl P).hom.continuous).cast
    (congrArg (fun v => incl P (vertex _ v)) (Subsingleton.elim (α := (groupHomology.N P) _⦋0⦌) _ _))
    (congrArg (fun v => incl P (vertex _ v)) (Subsingleton.elim (α := (groupHomology.N P) _⦋0⦌) _ _))

/-- The class in the fundamental group of `BP⁺` of an element of `P`. -/
noncomputable def classOf {P : Type u} [Group P] (g : P) : HomotopyGroup.Pi 1 (plusSpace P) (pt P) :=
  (piIso 0 (plusSpace P) (pt P)).symm (KanPi.mk (arc (loopOf g)))

/-- The isomorphism takes the class of `g` to the coset of `g`. -/
theorem piOneEquiv_classOf {P : Type u} [Group P] (g : P) : piOneEquiv P (classOf g) = g := by
  refine (coneCover.piOneEquiv (AcyclicCover.proj P) (AcyclicCover.mk_proj P)).symm_apply_eq.2 ?_
  refine (kanIso (Iso.refl (plusSpace P))
    (coneCover.proj_basePt _ (AcyclicCover.mk_proj P)) 0).symm_apply_eq.2 ?_
  refine ((piIso 0 (plusSpace P) (pt P)).apply_symm_apply _).trans ?_
  refine Eq.trans ?_ (congrArg _ (coneCover.piOneEquiv_apply (AcyclicCover.proj P)
    (AcyclicCover.mk_proj P) g).symm)
  refine Eq.trans ?_ (kanMap_mk _ _ _).symm
  refine congrArg KanPi.mk (Subtype.ext (sing_ext fun t => ?_))
  exact (coneCover.proj_liftPath (AcyclicCover.proj P) (AcyclicCover.mk_proj P) g _).symm

end plusSpace
