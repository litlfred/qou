import QOU.Transcendental.MathlibExt.RationalPlus.NerveToProj

/-!
# RationalPlus: `Hmap_nerveTo_bijective`

* `nerveTo`: the map from the nerve of `P` to the singular simplicial set of `BP⁺`.
* `Hmap_nerveTo_bijective`

Archimedean step: T3 `Hmap_nerveTo_bijective`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace plusSpace

open TopCat

variable (k : Type u) [CommRing k] (P : Type u) [Group P]

/-- The map from the nerve of `P` to the singular simplicial set of `BP⁺`. -/
noncomputable def nerveTo : N P ⟶ toSSet.obj (plusSpace P) :=
  sSetTopAdj.unit.app _ ≫ toSSet.map (incl P)

theorem Hmap_nerveTo_bijective (n : ℕ) : Function.Bijective (Hmap k (nerveTo P) n) := by
  have q : QuasiIso (classifyingSpace.compare k P ≫ (TopCat.chains k).map (incl P)) := inferInstance
  have e : classifyingSpace.compare k P ≫ (TopCat.chains k).map (incl P) =
      (nerveIso k P).inv ≫ (SSet.chains k).map (nerveTo P) := by
    rw [nerveTo, Functor.map_comp]
    exact Category.assoc _ _ _
  rw [e] at q
  have q' : QuasiIso ((SSet.chains k).map (nerveTo P)) := quasiIso_of_comp_left (nerveIso k P).inv _
  exact (ConcreteCategory.isIso_iff_bijective
    (HomologicalComplex.homologyMap ((SSet.chains k).map (nerveTo P)) n)).1 inferInstance

end plusSpace
