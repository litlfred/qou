import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.ClampOfGe

/-!
# DoubleCylinderHomology: `coe_clamp`

* `coe_clamp`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem coe_clamp (r : ℝ) : (clamp r : ℝ) = max 0 (min 1 r) := Set.coe_projIcc 0 1 (zero_le_one' ℝ) r

end TopCat.doubleCylinder
