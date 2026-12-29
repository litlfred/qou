import MathlibExt.PlusConstruction
import QOU.Transcendental.MathlibExt.RealizationFinite

/-!
# DoubleCylinderHomology: `cyl_zero`

* `cyl`: the cylinder in the mapping cone.
* `inr`: the cone point, as a map.
* `cyl_zero`

Archimedean step: T3 `cyl_zero`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- The cylinder in the mapping cone. -/
noncomputable def cyl : cylinder X ⟶ doubleCylinder f g := pushout.inl _ _

/-- The cone point, as a map. -/
noncomputable def inr : V ⟶ doubleCylinder f g := coprod.inr ≫ pushout.inr _ _

theorem cyl_zero : cylinderEnd X 0 ≫ cyl f g = f ≫ incl f g := by
  have := coprod.inl ≫= pushout.condition (f := coprod.desc (cylinderEnd X 0) (cylinderEnd X 1))
    (g := coprod.map f g)
  simp only [coprod.inl_desc_assoc, coprod.inl_map_assoc] at this
  exact this

end TopCat.doubleCylinder
