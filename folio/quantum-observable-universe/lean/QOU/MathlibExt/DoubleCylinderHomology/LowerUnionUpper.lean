import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.IsOpenUpper

/-!
# DoubleCylinderHomology: `lower_union_upper`

* `lower_union_upper`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem lower_union_upper : lower f g ∪ upper f g = Set.univ := by
  refine Set.eq_univ_of_forall fun p => ?_
  rcases lt_or_ge (height f g p : ℝ) (2 / 3) with h | h
  · exact Or.inl h
  · exact Or.inr (show (1 / 3 : ℝ) < _ by linarith)

end TopCat.doubleCylinder
