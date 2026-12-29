import QOU.Transcendental.MathlibExt.DoubleCylinderHomology
import MathlibExt.NerveChains
import QOU.Transcendental.MathlibExt.RealizationComparison

/-!
# PlusHomology: `compare_naturality`

* `compare`: the comparison of inhomogeneous chains with the singular chains of the classifying
  space.
* `quasiIso_compare`
* `compare_naturality`

Archimedean step: T3 `compare_naturality`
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
  have h : QuasiIso (groupHomology.nerveIso k G).inv := inferInstance
  have h' := SSet.quasiIso_compare k (nerve (SingleObj G))
  exact quasiIso_comp (groupHomology.nerveIso k G).inv (SSet.compare k (nerve (SingleObj G)))

theorem compare_naturality (f : G →* H) :
    groupHomology.chainsMap f (groupHomology.trivialMap k f) ≫ compare k H =
      compare k G ≫ (TopCat.chains k).map (map f) := by
  have h : groupHomology.chainsMap f (groupHomology.trivialMap k f) ≫ (groupHomology.nerveIso k H).inv =
      (groupHomology.nerveIso k G).inv ≫ (SSet.chains k).map (nerveMap (SingleObj.mapHom G H f)) := by
    rw [Iso.comp_inv_eq, Category.assoc]
    exact ((Iso.inv_comp_eq _).mpr (groupHomology.nerveIso_naturality (k := k) f)).symm
  exact (Category.assoc _ _ _).symm.trans <| (congrArg (· ≫ SSet.compare k (nerve (SingleObj H))) h).trans <|
    (Category.assoc _ _ _).trans <|
      (congrArg ((groupHomology.nerveIso k G).inv ≫ ·) (SSet.compare_naturality _)).trans
        (Category.assoc _ _ _).symm

end classifyingSpace
