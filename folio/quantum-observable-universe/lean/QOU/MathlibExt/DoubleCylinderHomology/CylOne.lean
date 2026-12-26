import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.CylZero

/-!
# DoubleCylinderHomology: `cyl_one`

* `cyl_one`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem cyl_one : cylinderEnd X 1 ≫ cyl f g = g ≫ inr f g := by
  have := coprod.inr ≫= pushout.condition (f := coprod.desc (cylinderEnd X 0) (cylinderEnd X 1))
    (g := coprod.map f g)
  simpa [cyl, inr] using this

end TopCat.doubleCylinder
