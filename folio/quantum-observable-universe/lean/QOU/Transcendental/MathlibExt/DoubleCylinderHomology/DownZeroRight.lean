import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.MidApply

/-!
# DoubleCylinderHomology: `down_zero_right`

* `down_zero_right`

Archimedean step: T3 `down_zero_right`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem down_zero_right (s : I) : down (s, 0) = 0 :=
  clamp_of_le (by have := s.2.1; simp; linarith)

end TopCat.doubleCylinder
