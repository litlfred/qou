import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.InclNeInr

/-!
# DoubleCylinderHomology: `cyl_eq_incl`

* `cyl_eq_incl`

Archimedean step: T3 `cyl_eq_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem cyl_eq_incl {x : X} {t : I} {y : Y} (h : cyl f g (x, t) = incl f g y) :
    t = 0 ∧ f x = y := by
  have e := congrArg (toEnds f g) h
  rw [toEnds_cyl, toEnds_incl] at e
  split_ifs at e with h₀ h₁
  · exact ⟨h₀, Sum.inl.inj (Option.some.inj e)⟩
  · exact absurd (Option.some.inj e) Sum.inr_ne_inl

end TopCat.doubleCylinder
