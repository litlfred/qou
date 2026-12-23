import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.IsClosedEmbeddingIncl

/-!
# DoubleCylinderHomology: `isClosed_image_inr`

* `isClosed_image_inr`: the image of a closed set in the end of the cylinder is closed.

Archimedean step: T3 `isClosed_image_inr`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- The image of a closed set in the end of the cylinder is closed. -/
theorem isClosed_image_inr {C : Set V} (hC : IsClosed C) : IsClosed (inr f g '' C) := by
  rw [isClosed_iff, Set.preimage_image_eq _ (inr_injective f g)]
  refine ⟨?_, ?_, hC⟩
  · have : cyl f g ⁻¹' (inr f g '' C) =
        {z : X × I | z.2 = 1} ∩ (fun z : X × I => g z.1) ⁻¹' C := by
      ext ⟨x, t⟩
      constructor
      · rintro ⟨y, hy, e⟩
        obtain ⟨h, rfl⟩ := cyl_eq_inr f g e.symm
        exact ⟨h, hy⟩
      · rintro ⟨h, hy⟩
        obtain rfl : t = 1 := h
        exact ⟨_, hy, (cyl_one_apply f g x).symm⟩
    rw [this]
    exact (isClosed_eq continuous_snd continuous_const).inter
      (hC.preimage (g.hom.continuous.comp continuous_fst))
  · convert isClosed_empty
    exact Set.eq_empty_of_forall_notMem fun y ⟨v, _, e⟩ => incl_ne_inr f g y v e.symm

end TopCat.doubleCylinder
