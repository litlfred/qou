import QOU.MathlibExt.DoubleCylinderHomology.IsClosedEmbeddingInr

/-!
# DoubleCylinderHomology: `isOpen_image_cyl`

* `isOpen_image_cyl`

Archimedean step: T3 `isOpen_image_cyl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem isOpen_image_cyl {W : Set (X × I)} (hW : IsOpen W) (h : ∀ z ∈ W, z.2 ≠ 0 ∧ z.2 ≠ 1) :
    IsOpen (cyl f g '' W) := by
  rw [isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · have hpre : cyl f g ⁻¹' (cyl f g '' W) = W := by
      refine Set.Subset.antisymm ?_ (Set.subset_preimage_image _ _)
      rintro z ⟨w, hw, e⟩
      rwa [cyl_injOn f g (h w hw).1 (h w hw).2 e.symm]
    exact (congrArg IsOpen hpre).mpr hW
  · convert isOpen_empty
    refine Set.eq_empty_of_forall_notMem fun y => ?_
    rintro ⟨⟨x, t⟩, hw, e⟩
    exact (h _ hw).1 (cyl_eq_incl f g e).1
  · convert isOpen_empty
    refine Set.eq_empty_of_forall_notMem fun v => ?_
    rintro ⟨⟨x, t⟩, hw, e⟩
    exact (h _ hw).2 (cyl_eq_inr f g e).1

end TopCat.doubleCylinder
