import MathlibExt.CategoryTheory.Linear.Regular
import Mathlib.CategoryTheory.Abelian.Basic

/-!
# Semisimple categories have generalised inverses

`regular_of_split`: in an abelian category in which every monomorphism splits, every morphism `f` has a
generalised inverse, a morphism `g` with `f ≫ g ≫ f = f`.
-/

set_option autoImplicit false

open CategoryTheory Limits

namespace CategoryTheory.RegularLinear

/-- An abelian category in which every monomorphism splits is regular: a morphism is an epimorphism followed
by a monomorphism, both split, and the sections compose to a generalised inverse. -/
theorem regular_of_split {C : Type*} [Category C] [Abelian C]
    (h : ∀ {X Y : C} (f : X ⟶ Y) [Mono f], IsSplitMono f) : Regular C := by
  intro X Y f
  have hm := h (image.ι f)
  have he : ∃ s : image f ⟶ X, s ≫ factorThruImage f = 𝟙 _ := by
    have hk := h (kernel.ι (factorThruImage f))
    let r := retraction (kernel.ι (factorThruImage f))
    have hr : kernel.ι (factorThruImage f) ≫ r = 𝟙 _ := IsSplitMono.id _
    have h0 : kernel.ι (factorThruImage f) ≫ (𝟙 X - r ≫ kernel.ι (factorThruImage f)) = 0 := by
      rw [Preadditive.comp_sub, ← Category.assoc, hr]; simp
    refine ⟨Abelian.epiDesc (factorThruImage f) _ h0, ?_⟩
    rw [← cancel_epi (factorThruImage f), ← Category.assoc, Abelian.comp_epiDesc, Preadditive.sub_comp,
      Category.assoc, kernel.condition]; simp
  obtain ⟨s, hs⟩ := he
  refine ⟨retraction (image.ι f) ≫ s, ?_⟩
  calc f ≫ (retraction (image.ι f) ≫ s) ≫ f
      = (factorThruImage f ≫ image.ι f) ≫ (retraction (image.ι f) ≫ s) ≫ (factorThruImage f ≫ image.ι f) := by
        rw [image.fac]
    _ = factorThruImage f ≫ (image.ι f ≫ retraction (image.ι f)) ≫ (s ≫ factorThruImage f) ≫ image.ι f := by
        simp only [Category.assoc]
    _ = f := by rw [IsSplitMono.id, hs]; simp

end CategoryTheory.RegularLinear
