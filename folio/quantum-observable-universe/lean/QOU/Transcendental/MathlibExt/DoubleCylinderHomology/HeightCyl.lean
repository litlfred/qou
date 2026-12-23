import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.IsOpenImageCyl

/-!
# DoubleCylinderHomology: `height_cyl`

* `height`: the height.
* `height_cyl`

Archimedean step: T3 `height_cyl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- The height. -/
noncomputable def height : C(doubleCylinder f g, I) :=
  ⟨fun p => (desc f g (Z := of (ULift.{u} I)) (ofHom ⟨fun z => ⟨z.2⟩, by fun_prop⟩)
    (ofHom (ContinuousMap.const _ ⟨0⟩)) (ofHom (ContinuousMap.const _ ⟨1⟩)) rfl rfl p).down,
    continuous_uliftDown.comp (Hom.hom _).continuous⟩

theorem height_cyl (z : X × I) : height f g (cyl f g z) = z.2 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (cyl_desc f g (Z := of (ULift.{u} I)) ..) z)

end TopCat.doubleCylinder
