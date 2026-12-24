import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.ToEndsIncl

/-!
# DoubleCylinderHomology: `toEnds_inr`

* `toEnds_inr`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem toEnds_inr (v : V) : toEnds f g (inr f g v) = some (Sum.inr v) := descFun_inr f g ..

end TopCat.doubleCylinder
