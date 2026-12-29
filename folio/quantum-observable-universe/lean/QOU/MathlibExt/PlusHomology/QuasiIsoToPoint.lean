import QOU.Transcendental.MathlibExt.PlusHomology.CompareNaturality

/-!
# PlusHomology: `quasiIso_toPoint`

* `quasiIso_toPoint`: the nerve of an acyclic group has the homology of a point.
* `quasiIso_of_isAcyclic`: an acyclic group has an acyclic classifying space.
-/

open CategoryTheory Limits Opposite Simplicial ChainComplex

universe u

variable {k : Type u} [CommRing k]

namespace classifyingSpace

variable {G H : Type u} [Group G] [Group H]

/-- The nerve of an acyclic group has the homology of a point. -/
theorem quasiIso_toPoint (hG : Group.IsAcyclic G) :
    QuasiIso ((SSet.chains k).map (SSet.toPoint (nerve (SingleObj G)))) := by
  refine SSet.quasiIso_of_acyclic ⟨fun x y => (groupHomology.barEquiv G 0).injective
    (Subsingleton.elim _ _)⟩ ((groupHomology.barEquiv G 0).symm 1) (fun n => ?_) _
  exact (hG k k n).of_iso
    ((HomologicalComplex.homologyFunctor _ _ (n + 1)).mapIso (groupHomology.nerveIso k G))

/-- An acyclic group has an acyclic classifying space. -/
theorem quasiIso_of_isAcyclic (hG : Group.IsAcyclic G) :
    QuasiIso ((TopCat.chains k).map (terminal.from (classifyingSpace G))) := by
  have d := SSet.quasiIso_toTop (k := k) _ (quasiIso_toPoint hG)
  have := SSet.contractibleSpace_toTop_stdSimplex.{u} 0
  have : ContractibleSpace (⊤_ TopCat.{u} : TopCat.{u}) :=
    (TopCat.homeoOfIso TopCat.terminalIsoPUnit.{u}).contractibleSpace
  have e := TopCat.quasiIso_of_contractible (k := k) (terminal.from (SSet.toTop.{u}.obj Δ[0]))
  have g : terminal.from (classifyingSpace G) = SSet.toTop.map (SSet.toPoint _) ≫ terminal.from _ :=
    Subsingleton.elim _ _
  have h : (TopCat.chains k).map (terminal.from (classifyingSpace G)) =
      (TopCat.chains k).map (SSet.toTop.map (SSet.toPoint (nerve (SingleObj G)))) ≫
        (TopCat.chains k).map (terminal.from (SSet.toTop.{u}.obj Δ[0])) :=
    (congrArg (TopCat.chains k).map g).trans ((TopCat.chains k).map_comp _ _)
  exact (congrArg (fun φ => QuasiIso φ) h).mpr (quasiIso_comp (hφ := d) (hφ' := e) _ _)

end classifyingSpace
