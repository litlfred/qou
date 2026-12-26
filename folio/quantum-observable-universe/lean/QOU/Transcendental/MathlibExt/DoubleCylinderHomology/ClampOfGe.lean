import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.ClampOfLe

/-!
# DoubleCylinderHomology: `clamp_of_ge`

* `clamp_of_ge`

Archimedean step: T3 `clamp_of_ge`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem clamp_of_ge {r : ℝ} (h : 1 ≤ r) : clamp r = 1 := Set.projIcc_of_right_le (zero_le_one' ℝ) h

end TopCat.doubleCylinder
