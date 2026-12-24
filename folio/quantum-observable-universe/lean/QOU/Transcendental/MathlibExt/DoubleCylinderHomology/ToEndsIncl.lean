import QOU.MathlibExt.DoubleCylinderHomology.ToEndsCyl

/-!
# DoubleCylinderHomology: `toEnds_incl`

* `toEnds_incl`

Archimedean step: T3 `toEnds_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem toEnds_incl (y : Y) : toEnds f g (incl f g y) = some (Sum.inl y) := descFun_incl f g ..

end TopCat.doubleCylinder
