import QOU.Transcendental.MathlibExt.ConeCoverHomology
import QOU.Transcendental.MathlibExt.CoveringHomotopyGroup

/-!
# The universal covering of the plus construction

Let `N` be the largest perfect subgroup of `P`. The space `BP⁺` has a simply connected covering
`plusSpace.cover P` with the homology of `N`, and with the homotopy groups of `BP⁺` in degrees at least
`2`. For `P = GL(R)` the group `N` is the commutator subgroup, by the Whitehead lemma.
-/

open CategoryTheory TopCat ChainComplex

universe u

namespace AcyclicCover

variable (P : Type u) [Group P]

instance normal_range_proj : (proj P).range.Normal where
  conj_mem x hx g := by
    have h : (proj P).range.map (MulAut.conj g).toMonoidHom ≤ (proj P).range := by
      refine le_range_proj _ ?_
      rw [← Subgroup.map_commutator, commutator_range_proj]
    exact h ⟨x, hx, rfl⟩

theorem mk_proj (x : AcyclicCover P) :
    QuotientGroup.mk' (proj P).range (proj P x) = 1 := (QuotientGroup.eq_one_iff _).mpr ⟨x, rfl⟩

end AcyclicCover

namespace plusSpace

variable (P : Type u) [Group P]

/-- The universal covering of the plus construction. -/
noncomputable abbrev cover : TopCat.{u} :=
  coneCover (AcyclicCover.proj P) (AcyclicCover.mk_proj P)

/-- The covering map. -/
noncomputable abbrev coverProj : cover P ⟶ plusSpace P :=
  coneCover.proj (AcyclicCover.proj P) (AcyclicCover.mk_proj P)

theorem isCoveringMap_coverProj : IsCoveringMap (coverProj P) := coneCover.isCoveringMap_proj _ _

instance simplyConnectedSpace_cover : SimplyConnectedSpace (cover P) :=
  coneCover.simplyConnectedSpace _ _ (QuotientGroup.mk'_surjective _) (QuotientGroup.ker_mk' _)

/-- The covering has the homotopy groups of the plus construction in degrees at least `2`. -/
theorem bijective_coverProj {N : Type*} [DecidableEq N] [Nontrivial N] {e : cover P}
    {x : plusSpace P} (h : coverProj P e = x) :
    Function.Bijective (HomotopyGroupFunctor.homotopyGroupMap (N := N) (coverProj P).hom h) :=
  (isCoveringMap_coverProj P).bijective_homotopyGroupMap h

/-- The homology of the covering is the homology of the largest perfect subgroup. -/
noncomputable def coverHomologyIso (k : Type u) [CommRing k] (n : ℕ) :
    groupHomology (Rep.trivial k (QuotientGroup.mk' (AcyclicCover.proj P).range).ker k) n ≅
      ((TopCat.chains k).obj (cover P)).homology n :=
  coneCover.homologyIso k _ _ (QuotientGroup.mk'_surjective _) AcyclicCover.isAcyclic n

end plusSpace
