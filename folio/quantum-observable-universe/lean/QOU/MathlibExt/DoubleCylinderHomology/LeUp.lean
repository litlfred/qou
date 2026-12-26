import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.DownLe

/-!
# DoubleCylinderHomology: `le_up`

* `le_up`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem le_up (s t : I) : t ≤ up (s, t) := by
  rw [← Subtype.coe_le_coe, up_apply, coe_clamp]
  have hs := s.2.1
  have ht := t.2.1
  refine le_max_of_le_right (le_min t.2.2 ?_)
  nlinarith

end TopCat.doubleCylinder
