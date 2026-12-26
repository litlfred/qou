import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.DownZeroLeft

/-!
# DoubleCylinderHomology: `up_zero_right`

* `up_zero_right`
* `up_one_right`
* `up_zero_left`
* `mid_zero_right`
* `mid_one_right`
* `mid_zero_left`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem up_zero_right (s : I) : up (s, 0) = 0 := clamp_of_le (by simp)

theorem up_one_right (s : I) : up (s, 1) = 1 := clamp_of_ge (by have := s.2.1; simp; linarith)

theorem up_zero_left (t : I) : up (0, t) = t := by rw [up_apply]; simp [clamp_coe]

theorem mid_zero_right (s : I) : mid (s, 0) = 0 := by
  rw [mid_apply]; exact clamp_of_le (by norm_num)

theorem mid_one_right (s : I) : mid (s, 1) = 1 := by
  rw [mid_apply]; exact clamp_of_ge (by norm_num)

theorem mid_zero_left (t : I) : mid (0, t) = t := by rw [mid_apply]; simp [clamp_coe]

end TopCat.doubleCylinder
