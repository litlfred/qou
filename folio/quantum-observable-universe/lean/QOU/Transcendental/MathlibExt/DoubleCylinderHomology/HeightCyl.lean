import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.IsOpenImageCyl

set_option backward.isDefEq.respectTransparency false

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

theorem height_cyl (z : X × I) : height f g (cyl f g z) = z.2 := by
  have hc : Continuous fun z : X × I => (⟨z.2⟩ : ULift.{u} I) := by fun_prop
  have := ConcreteCategory.congr_hom (cyl_desc f g (Z := of (ULift.{u} I)) (ofHom ⟨_, hc⟩)
    (ofHom (ContinuousMap.const _ ⟨0⟩)) (ofHom (ContinuousMap.const _ ⟨1⟩)) rfl rfl) z
  exact congrArg ULift.down this

end TopCat.doubleCylinder
