import QOU.MathlibExt.DoubleCylinderHomology.DescFunInr

/-!
# DoubleCylinderHomology: `exists_point`

* `exists_point`

Archimedean step: T3 `exists_point`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem exists_point (p : doubleCylinder f g) :
    (∃ z : X × I, cyl f g z = p) ∨ (∃ y, incl f g y = p) ∨ ∃ v, inr f g v = p := by
  let P (p : doubleCylinder f g) : ULift.{u} Prop :=
    ⟨(∃ z : X × I, cyl f g z = p) ∨ (∃ y, incl f g y = p) ∨ ∃ v, inr f g v = p⟩
  have h : SSet.toTrivial P = SSet.toTrivial fun _ => ⟨True⟩ := by
    apply hom_ext
    · ext z; exact congrArg ULift.up (eq_true (Or.inl ⟨z, rfl⟩))
    · ext y; exact congrArg ULift.up (eq_true (Or.inr (Or.inl ⟨y, rfl⟩)))
    · ext v; exact congrArg ULift.up (eq_true (Or.inr (Or.inr ⟨v, rfl⟩)))
  exact of_eq_true (congrArg ULift.down (ConcreteCategory.congr_hom h p))

end TopCat.doubleCylinder
