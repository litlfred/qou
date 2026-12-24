import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.IsOpenIff

/-!
# DoubleCylinderHomology: `isClosed_iff`

* `isClosed_iff`

Archimedean step: T3 `isClosed_iff`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem isClosed_iff (C : Set (doubleCylinder f g)) : IsClosed C ↔
    IsClosed (cyl f g ⁻¹' C) ∧ IsClosed (incl f g ⁻¹' C) ∧ IsClosed (inr f g ⁻¹' C) := by
  simp only [← isOpen_compl_iff, isOpen_iff, Set.preimage_compl]

end TopCat.doubleCylinder
