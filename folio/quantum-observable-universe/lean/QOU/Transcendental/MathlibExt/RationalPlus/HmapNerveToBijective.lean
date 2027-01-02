import QOU.Transcendental.MathlibExt.RationalPlus.CompareEq

/-!
# RationalPlus: `Hmap_nerveTo_bijective`

* `Hmap_nerveTo_bijective`: the map from the nerve of the kernel to the covering is an isomorphism
  on homology.

Archimedean step: T3 `Hmap_nerveTo_bijective`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace TopCat.coneCover

variable (k : Type u) [CommRing k] {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The map from the nerve of the kernel to the covering is an isomorphism on homology. -/
theorem Hmap_nerveTo_bijective (hπ : Function.Surjective π) (hA : Group.IsAcyclic A) (n : ℕ) :
    Function.Bijective (Hmap k (nerveTo a h) n) := by
  have q := quasiIso_compare (k := k) a h hπ hA
  rw [compare_eq] at q
  have q' : QuasiIso ((SSet.chains k).map (nerveTo a h)) := 
    (quasiIso_iff_comp_left (nerveIso k π.ker).inv _).1 q
  exact (ConcreteCategory.isIso_iff_bijective
    (HomologicalComplex.homologyMap ((SSet.chains k).map (nerveTo a h)) n)).1 inferInstance

end TopCat.coneCover
