import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.DownOneLeft

/-!
# DoubleCylinderHomology: `up_one_left`

* `up_one_left`
* `half`: the middle of the interval.
* `mid_coe`
* `mid_one_left`
* `lower`: the part near `Y`.
* `upper`: the part near the cone point.
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem up_one_left {t : I} (h : 1 / 3 < (t : ℝ)) : up (1, t) = 1 :=
  clamp_of_ge (by simp; linarith)

/-- The middle of the interval. -/
noncomputable def half : I := ⟨1 / 2, by norm_num, by norm_num⟩

theorem mid_coe (s : I) {t : I} (h : 1 / 3 < (t : ℝ)) (h' : (t : ℝ) < 2 / 3) :
    (mid (s, t) : ℝ) = (1 - (s : ℝ)) * t + s * (1 / 2) := by
  have hs := s.2.1
  have hs' := s.2.2
  rw [mid_apply, coe_clamp, min_eq_right (by linarith : (1 / 2 : ℝ) ≤ 3 * t),
    max_eq_left (by linarith : 3 * (t : ℝ) - 5 / 2 ≤ 0), add_zero, min_eq_right, max_eq_right]
  · nlinarith
  · nlinarith

theorem mid_one_left {t : I} (h : 1 / 3 < (t : ℝ)) (h' : (t : ℝ) < 2 / 3) : mid (1, t) = half :=
  Subtype.ext (by rw [mid_coe 1 h h']; simp [half])

/-- The part near `Y`. -/
def lower : Set (doubleCylinder f g) := {p | (height f g p : ℝ) < 2 / 3}

/-- The part near the cone point. -/
def upper : Set (doubleCylinder f g) := {p | 1 / 3 < (height f g p : ℝ)}

end TopCat.doubleCylinder
