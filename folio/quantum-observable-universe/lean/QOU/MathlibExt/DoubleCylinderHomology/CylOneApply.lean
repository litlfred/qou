import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.CylZeroApply

/-!
# DoubleCylinderHomology: `cyl_one_apply`

* `cyl_one_apply`
* `descFun`: a function out of the mapping cone.
* `descFun_cyl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem cyl_one_apply (x : X) : cyl f g (x, 1) = inr f g (g x) :=
  ConcreteCategory.congr_hom (cyl_one f g) x

/-- A function out of the mapping cone. -/
noncomputable def descFun {S : Type u} (a : X × I → S) (b : Y → S) (c : V → S)
    (h₀ : ∀ x, a (x, 0) = b (f x)) (h₁ : ∀ x, a (x, 1) = c (g x)) : doubleCylinder f g → S :=
  desc f g (Z := TopCat.trivial.obj S) (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b)
    (SSet.toTrivial c) (by ext x; exact h₀ x) (by ext x; exact h₁ x)

section

variable {S : Type u} (a : X × I → S) (b : Y → S) (c : V → S)
    (h₀ : ∀ x, a (x, 0) = b (f x)) (h₁ : ∀ x, a (x, 1) = c (g x))

theorem descFun_cyl (z : X × I) : descFun f g a b c h₀ h₁ (cyl f g z) = a z :=
  ConcreteCategory.congr_hom (cyl_desc f g (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial c) _ _) z

end

end TopCat.doubleCylinder
