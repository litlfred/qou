import QOU.Transcendental.MathlibExt.SmallChains
import MathlibExt.ConeAcyclic

/-!
# ExcisionGluing: `subMap`

* `subMap`: the inclusion of a subset in another.
* `restrict`: the restriction of a map to the preimage of a subset.
* `toSmall`: the singular set of a member of a family, in the small simplices.
-/

open CategoryTheory Opposite Simplicial Limits ChainComplex

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

/-- The inclusion of a subset in another. -/
abbrev subMap {U V : Set X} (h : U ⊆ V) : of U ⟶ of V :=
  ofHom ⟨Set.inclusion h, continuous_inclusion h⟩

/-- The restriction of a map to the preimage of a subset. -/
abbrev restrict (f : X ⟶ Y) (V : Set Y) : of (f ⁻¹' V) ⟶ of V :=
  ofHom ⟨V.restrictPreimage f, f.hom.continuous.restrictPreimage⟩

/-- The singular set of a member of a family, in the small simplices. -/
noncomputable def toSmall {𝒰 : Set (Set X)} {U : Set X} (hU : U ∈ 𝒰) : toSSet.obj (of U) ⟶ (small 𝒰).toSSet where
  app m := TypeCat.ofHom fun s => ⟨(toSSet.map (subι U)).app m s, U, hU, by
    rintro _ ⟨p, rfl⟩; exact (toSSetObjEquiv (of U) m s p).2⟩
  naturality m m' θ := by
    refine ConcreteCategory.hom_ext _ _ fun s => ?_
    apply Subtype.ext
    exact ConcreteCategory.congr_hom ((toSSet.map (subι U)).naturality θ) s

end TopCat
