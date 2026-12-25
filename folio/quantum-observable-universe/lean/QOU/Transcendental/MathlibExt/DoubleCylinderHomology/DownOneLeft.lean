import QOU.MathlibExt.DoubleCylinderHomology.LeUp

/-!
# DoubleCylinderHomology: `down_one_left`

* `down_one_left`

Archimedean step: T3 `down_one_left`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem down_one_left {t : I} (h : (t : ℝ) < 2 / 3) : down (1, t) = 0 :=
  clamp_of_le (by simp; linarith)

end TopCat.doubleCylinder
