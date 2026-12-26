import QOU.MathlibExt.PlusHomology.QuasiIsoToPoint

/-!
# The plus construction does not change homology

* `classifyingSpace.homologyIso`: `H_n(G; k) ≅ H_n(BG; k)`, natural in `G`.
* `plusSpace.quasiIso_incl`: `BP ⟶ BP⁺` is an isomorphism on homology with coefficients in any
  commutative ring, for every group `P`.
* `plusSpace.homologyIso`: `H_n(P; k) ≅ H_n(BP⁺; k)`, natural in `P`.

Archimedean step: T3 `homologyIso_naturality`
-/

open CategoryTheory Limits Opposite Simplicial ChainComplex

universe u

variable {k : Type u} [CommRing k]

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
