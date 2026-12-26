import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.CylEqIncl

/-!
# DoubleCylinderHomology: `cyl_eq_inr`

* `cyl_eq_inr`
* `cyl_injOn`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem cyl_eq_inr {x : X} {t : I} {v : V} (h : cyl f g (x, t) = inr f g v) :
    t = 1 ∧ g x = v := by
  have e := congrArg (toEnds f g) h
  rw [toEnds_cyl, toEnds_inr] at e
  split_ifs at e with h₀ h₁
  · exact absurd (Option.some.inj e) Sum.inl_ne_inr
  · exact ⟨h₁, Sum.inr.inj (Option.some.inj e)⟩

theorem cyl_injOn {z z' : X × I} (h₀ : z.2 ≠ 0) (h₁ : z.2 ≠ 1) (h : cyl f g z' = cyl f g z) :
    z' = z := by
  let G := descFun f g (S := Option (X × I))
    (fun z => if z.2 = 0 ∨ z.2 = 1 then none else some z)
    (fun _ => none) (fun _ => none) (by simp) (by simp)
  have e : (if z'.2 = 0 ∨ z'.2 = 1 then none else some z') = if z.2 = 0 ∨ z.2 = 1 then none else
    some z := ((descFun_cyl f g ..).symm.trans (congrArg G h)).trans (descFun_cyl f g ..)
  rw [if_neg (not_or.mpr ⟨h₀, h₁⟩)] at e
  split_ifs at e
  exact Option.some.inj e

end TopCat.doubleCylinder
