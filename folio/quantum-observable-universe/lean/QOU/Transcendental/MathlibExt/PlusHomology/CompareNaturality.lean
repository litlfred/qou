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

end classifyingSpace
