import QOU.MathlibExt.DoubleCylinderHomology.CylEqInr

/-!
# DoubleCylinderHomology: `isClosedEmbedding_incl`

* `isClosedEmbedding_incl`

Archimedean step: T3 `isClosedEmbedding_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem isClosedEmbedding_incl : IsClosedEmbedding (incl f g) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (incl f g).hom.continuous
    (incl_injective f g) fun C hC => ?_
  rw [isClosed_iff, Set.preimage_image_eq _ (incl_injective f g)]
  refine ⟨?_, hC, ?_⟩
  · have : cyl f g ⁻¹' (incl f g '' C) =
        {z : X × I | z.2 = 0} ∩ (fun z : X × I => f z.1) ⁻¹' C := by
      ext ⟨x, t⟩
      constructor
      · rintro ⟨y, hy, e⟩
        obtain ⟨h, rfl⟩ := cyl_eq_incl f g e.symm
        exact ⟨h, hy⟩
      · rintro ⟨h, hy⟩
        obtain rfl : t = 0 := h
        exact ⟨_, hy, (cyl_zero_apply f g x).symm⟩
    rw [this]
    exact (isClosed_eq continuous_snd continuous_const).inter
      (hC.preimage (f.hom.continuous.comp continuous_fst))
  · convert isClosed_empty
    exact Set.eq_empty_of_forall_notMem fun v ⟨y, _, e⟩ => incl_ne_inr f g y v e

end TopCat.doubleCylinder
