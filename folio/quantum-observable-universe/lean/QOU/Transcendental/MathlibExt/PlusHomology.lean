import QOU.Transcendental.MathlibExt.DoubleCylinderHomology
import MathlibExt.NerveChains
import QOU.Transcendental.MathlibExt.RealizationComparison

/-!
# The plus construction does not change homology

* `classifyingSpace.homologyIso`: `H_n(G; k) ≅ H_n(BG; k)`, natural in `G`.
* `plusSpace.quasiIso_incl`: `BP ⟶ BP⁺` is an isomorphism on homology with coefficients in any
  commutative ring, for every group `P`.
* `plusSpace.homologyIso`: `H_n(P; k) ≅ H_n(BP⁺; k)`, natural in `P`.
-/

open CategoryTheory Limits Opposite Simplicial ChainComplex

universe u

variable {k : Type u} [CommRing k]

namespace classifyingSpace

variable {G H : Type u} [Group G] [Group H]

variable (k) in
/-- The comparison of inhomogeneous chains with the singular chains of the classifying space. -/
noncomputable def compare (G : Type u) [Group G] :
    groupHomology.inhomogeneousChains (Rep.trivial k G k) ⟶
      (TopCat.chains k).obj (classifyingSpace G) :=
  (groupHomology.nerveIso k G).inv ≫ SSet.compare k (nerve (SingleObj G))

instance quasiIso_compare : QuasiIso (compare k G) := by
  have := SSet.quasiIso_compare k (nerve (SingleObj G))
  rw [compare]; infer_instance

theorem compare_naturality (f : G →* H) :
    groupHomology.chainsMap f (groupHomology.trivialMap k f) ≫ compare k H =
      compare k G ≫ (TopCat.chains k).map (map f) := by
  have := groupHomology.nerveIso_naturality (k := k) f
  rw [compare, compare, Category.assoc, map, ← SSet.compare_naturality, ← Category.assoc,
    ← Category.assoc]
  congr 1
  rw [Iso.comp_inv_eq, Category.assoc, this, Iso.inv_hom_id_assoc]

/-- An acyclic group has an acyclic classifying space. -/
theorem quasiIso_of_isAcyclic (hG : Group.IsAcyclic G) :
    QuasiIso ((TopCat.chains k).map (terminal.from (classifyingSpace G))) := by
  let f : nerve (SingleObj G) ⟶ (Δ[0] : SSet.{u}) :=
    { app := fun n _ => SSet.stdSimplex.const 0 0 n
      naturality := fun _ _ _ => rfl }
  have h : QuasiIso ((SSet.chains k).map f) := by
    refine SSet.quasiIso_of_acyclic ⟨fun x y => (groupHomology.barEquiv G 0).injective
      (Subsingleton.elim _ _)⟩ ((groupHomology.barEquiv G 0).symm 1) (fun n => ?_) f
    exact (hG k k n).of_iso
      ((HomologicalComplex.homologyFunctor _ _ (n + 1)).mapIso (groupHomology.nerveIso k G))
  have a := SSet.quasiIso_compare k (nerve (SingleObj G))
  have b := SSet.quasiIso_compare k (Δ[0] : SSet.{u})
  have c : QuasiIso (SSet.compare k (nerve (SingleObj G)) ≫
      (TopCat.chains k).map (SSet.toTop.map f)) := by
    rw [← SSet.compare_naturality]; infer_instance
  have d := quasiIso_of_comp_left (SSet.compare k (nerve (SingleObj G))) _ (hφφ' := c)
  have := SSet.contractibleSpace_toTop_stdSimplex.{u} 0
  have : ContractibleSpace (⊤_ TopCat.{u} : TopCat.{u}) :=
    (TopCat.homeoOfIso TopCat.terminalIsoPUnit.{u}).contractibleSpace
  have e := TopCat.quasiIso_of_contractible (k := k) (terminal.from (SSet.toTop.{u}.obj Δ[0]))
  have g : terminal.from (classifyingSpace G) = SSet.toTop.map f ≫ terminal.from _ :=
    Subsingleton.elim _ _
  rw [g, Functor.map_comp]
  infer_instance

end classifyingSpace

namespace plusSpace

variable {P P' : Type u} [Group P] [Group P']

/-- **The plus construction does not change homology.** -/
instance quasiIso_incl : QuasiIso ((TopCat.chains k).map (incl P)) :=
  TopCat.doubleCylinder.quasiIso_incl _ _ k
    (classifyingSpace.quasiIso_of_isAcyclic AcyclicCover.isAcyclic)

variable (k) in
/-- The homology of a group is the homology of its plus construction. -/
noncomputable def homologyIso (P : Type u) [Group P] (n : ℕ) :
    groupHomology (Rep.trivial k P k) n ≅
      ((TopCat.chains k).obj (plusSpace P)).homology n :=
  isoOfQuasiIsoAt (classifyingSpace.compare k P ≫ (TopCat.chains k).map (incl P)) n

theorem homologyIso_naturality (f : P →* P') (n : ℕ) :
    groupHomology.map f (groupHomology.trivialMap k f) n ≫ (homologyIso k P' n).hom =
      (homologyIso k P n).hom ≫
        HomologicalComplex.homologyMap ((TopCat.chains k).map (map f)) n := by
  simp only [homologyIso, isoOfQuasiIsoAt_hom, groupHomology.map,
    ← HomologicalComplex.homologyMap_comp]
  rw [← Category.assoc, classifyingSpace.compare_naturality, Category.assoc, Category.assoc,
    ← Functor.map_comp, ← Functor.map_comp, incl_map]

end plusSpace
