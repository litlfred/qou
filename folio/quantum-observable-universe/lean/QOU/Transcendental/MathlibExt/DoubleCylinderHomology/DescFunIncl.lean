import QOU.MathlibExt.DoubleCylinderHomology.CylOneApply

/-!
# DoubleCylinderHomology: `descFun_incl`

* `descFun_incl`

Archimedean step: T3 `descFun_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable {S : Type u} (a : X × I → S) (b : Y → S) (c : V → S)
    (h₀ : ∀ x, a (x, 0) = b (f x)) (h₁ : ∀ x, a (x, 1) = c (g x))

theorem descFun_incl (y : Y) : descFun f g a b c h₀ h₁ (incl f g y) = b y :=
  ConcreteCategory.congr_hom (incl_desc f g (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial c) _ _) y

end

end TopCat.doubleCylinder
