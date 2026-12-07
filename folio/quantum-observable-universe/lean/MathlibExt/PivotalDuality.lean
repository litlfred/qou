/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.PivotalCategory

namespace MathlibExt

open CategoryTheory MonoidalCategory

universe v u

section Scalars

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- **Eckmann–Hilton for the monoidal unit.** -/
theorem endUnit_comm (f g : 𝟙_ C ⟶ 𝟙_ C) : f ≫ g = g ≫ f := by
  have h := whisker_exchange f g
  rw [id_whiskerLeft, whiskerRight_id] at h
  simp only [unitors_equal, unitors_inv_equal, Category.assoc, Iso.inv_hom_id_assoc, cancel_epi] at h
  simp only [← Category.assoc] at h
  exact ((cancel_mono _).mp h).symm

end Scalars

section Pivotal

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [PivotalCategory C]

open PivotalCategory


/-- The transported evaluation `X ⊗ Xᘁ ⟶ 𝟙`. -/
noncomputable def pivEv (X : C) : X ⊗ (X : C)ᘁ ⟶ 𝟙_ C :=
  ((pivotorApp X).hom ▷ (X : C)ᘁ) ≫ ε_ ((X : C)ᘁ) (((X : C)ᘁ : C)ᘁ)

theorem pivEv_dinat {X Y : C} (f : X ⟶ Y) :
    (X ◁ rightAdjointMate f) ≫ pivEv X = (f ▷ (Y : C)ᘁ) ≫ pivEv Y := by
  unfold pivEv
  rw [whisker_exchange_assoc,
    ← rightAdjointMate_comp_evaluation (rightAdjointMate f), ← Category.assoc,
    ← comp_whiskerRight, ← pivotor_naturality, comp_whiskerRight, Category.assoc]

end Pivotal

end MathlibExt
