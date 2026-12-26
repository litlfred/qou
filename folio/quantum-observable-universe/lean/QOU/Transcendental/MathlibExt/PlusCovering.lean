import QOU.Transcendental.MathlibExt.PlusCovering.BijectiveCoverProj

/-!
# The universal covering of the plus construction

Let `N` be the largest perfect subgroup of `P`. The space `BP⁺` has a simply connected covering
`plusSpace.cover P` with the homology of `N`, and with the homotopy groups of `BP⁺` in degrees at least
`2`. For `P = GL(R)` the group `N` is the commutator subgroup, by the Whitehead lemma.
-/

open CategoryTheory TopCat ChainComplex

universe u

namespace plusSpace

variable (P : Type u) [Group P]

/-- The homology of the covering is the homology of the largest perfect subgroup. -/
noncomputable def coverHomologyIso (k : Type u) [CommRing k] (n : ℕ) :
    groupHomology (Rep.trivial k (QuotientGroup.mk' (AcyclicCover.proj P).range).ker k) n ≅
      ((TopCat.chains k).obj (cover P)).homology n :=
  coneCover.homologyIso k _ _ (QuotientGroup.mk'_surjective _) AcyclicCover.isAcyclic n

end plusSpace
