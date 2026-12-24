import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.DescFunIncl

/-!
# DoubleCylinderHomology: `descFun_inr`

* `descFun_inr`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable {S : Type u} (a : X × I → S) (b : Y → S) (c : V → S)
    (h₀ : ∀ x, a (x, 0) = b (f x)) (h₁ : ∀ x, a (x, 1) = c (g x))

theorem descFun_inr (v : V) : descFun f g a b c h₀ h₁ (inr f g v) = c v :=
  ConcreteCategory.congr_hom (inr_desc f g (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial c) _ _) v

end

end TopCat.doubleCylinder
