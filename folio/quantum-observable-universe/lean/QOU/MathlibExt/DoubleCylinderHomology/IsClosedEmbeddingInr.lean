import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.IsClosedImageInr

/-!
# DoubleCylinderHomology: `isClosedEmbedding_inr`

* `isClosedEmbedding_inr`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem isClosedEmbedding_inr : IsClosedEmbedding (inr f g) :=
  .of_continuous_injective_isClosedMap (inr f g).hom.continuous (inr_injective f g) fun _ =>
    isClosed_image_inr f g

end TopCat.doubleCylinder
