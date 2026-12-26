import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.QuasiIsoToUpper

/-!
# DoubleCylinderHomology: `half_mem`

* `half_mem`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable (k : Type u) [Ring k]

theorem half_mem (x : X) : cyl f g (x, half) ∈ lower f g ∩ upper f g := by
  have h : (height f g (cyl f g (x, half)) : ℝ) = 1 / 2 := congrArg Subtype.val (height_cyl f g _)
  exact ⟨show (height f g _ : ℝ) < 2 / 3 by rw [h]; norm_num,
    show (1 / 3 : ℝ) < height f g _ by rw [h]; norm_num⟩

end TopCat.doubleCylinder
