import QOU.MathlibExt.DoubleCylinderHomology.UpZeroRight

/-!
# DoubleCylinderHomology: `down_le`

* `down_le`

Archimedean step: T3 `down_le`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem down_le (s t : I) : down (s, t) ≤ t := by
  rw [← Subtype.coe_le_coe, down_apply, coe_clamp]
  have hs := s.2.1
  have ht := t.2.2
  refine max_le t.2.1 ((min_le_right _ _).trans ?_)
  nlinarith

end TopCat.doubleCylinder
