import QOU.Transcendental.MathlibExt.ConeCoverHomology.QuasiIsoCompare

/-!
# ConeCoverHomology: `compare_proj`

* `compare_proj`: on the homology of the covering, the projection is induced by the inclusion of
  the kernel.

Archimedean step: T3 `compare_proj`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology ChainComplex

universe u

namespace TopCat.coneCover

open SSet

variable {k : Type u} [CommRing k] {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- On the homology of the covering, the projection is induced by the inclusion of the kernel. -/
theorem compare_proj : compare k a h ≫ (TopCat.chains k).map (proj a h) =
    groupHomology.chainsMap π.ker.subtype (groupHomology.trivialMap k π.ker.subtype) ≫
      classifyingSpace.compare k P ≫
        (TopCat.chains k).map (mappingCone.incl (classifyingSpace.map a)) := by
  have e₁ : incl a h ≫ proj a h =
      toTop.map (nerveCover.proj π) ≫ mappingCone.incl (classifyingSpace.map a) :=
    doubleCylinder.incl_map ..
  have e₂ : toTop.map (nerveCover.ofKer π) ≫ toTop.map (nerveCover.proj π) =
      classifyingSpace.map π.ker.subtype := (toTop.map_comp _ _).symm
  rw [reassoc_of% classifyingSpace.compare_naturality (k := k) π.ker.subtype, compare]
  simp only [Category.assoc, ← Functor.map_comp]
  rw [e₁, ← e₂]
  exact congrArg (classifyingSpace.compare k π.ker ≫ ·) (((chains k).map_comp _ _).symm.trans
    (congrArg (chains k).map (Category.assoc _ _ _).symm))

end TopCat.coneCover
