import QOU.Transcendental.MathlibExt.PlusCovering.IsCoveringMapCoverProj

/-!
# PlusCovering: `bijective_coverProj`

* `simplyConnectedSpace_cover`
* `bijective_coverProj`: the covering has the homotopy groups of the plus construction in degrees
  at least `2`.

Archimedean step: T3 `bijective_coverProj`
-/

open CategoryTheory TopCat ChainComplex

universe u

namespace plusSpace

variable (P : Type u) [Group P]

instance simplyConnectedSpace_cover : SimplyConnectedSpace (cover P) :=
  coneCover.simplyConnectedSpace _ _ (QuotientGroup.mk'_surjective _) (QuotientGroup.ker_mk' _)

/-- The covering has the homotopy groups of the plus construction in degrees at least `2`. -/
theorem bijective_coverProj {N : Type*} [DecidableEq N] [Nontrivial N] {e : cover P}
    {x : plusSpace P} (h : coverProj P e = x) :
    Function.Bijective (HomotopyGroupFunctor.homotopyGroupMap (N := N) (coverProj P).hom h) :=
  (isCoveringMap_coverProj P).bijective_homotopyGroupMap h

end plusSpace
