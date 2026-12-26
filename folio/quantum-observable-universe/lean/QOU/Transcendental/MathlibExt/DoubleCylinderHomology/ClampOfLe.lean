import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.ClampCoe

/-!
# DoubleCylinderHomology: `clamp_of_le`

* `clamp_of_le`

Archimedean step: T3 `clamp_of_le`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem clamp_of_le {r : ℝ} (h : r ≤ 0) : clamp r = 0 := Set.projIcc_of_le_left (zero_le_one' ℝ) h

end TopCat.doubleCylinder
