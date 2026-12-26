import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.ExistsPoint

/-!
# DoubleCylinderHomology: `isOpen_iff`

* `isOpen_iff`

Archimedean step: T3 `isOpen_iff`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem isOpen_iff (U : Set (doubleCylinder f g)) :
    IsOpen U ↔ IsOpen (cyl f g ⁻¹' U) ∧ IsOpen (incl f g ⁻¹' U) ∧ IsOpen (inr f g ⁻¹' U) := by
  refine ⟨fun h => ⟨h.preimage (cyl f g).hom.continuous, h.preimage (incl f g).hom.continuous,
    h.preimage (inr f g).hom.continuous⟩, fun ⟨h₁, h₂, h₃⟩ => ?_⟩
  let q : doubleCylinder f g ⟶ of (ULift.{u} Prop) :=
    desc f g
      (ofHom ⟨fun z => ⟨cyl f g z ∈ U⟩, continuous_uliftUp.comp (isOpen_iff_continuous_mem.mp h₁)⟩)
      (ofHom ⟨fun y => ⟨incl f g y ∈ U⟩, continuous_uliftUp.comp (isOpen_iff_continuous_mem.mp h₂)⟩)
      (ofHom ⟨fun v => ⟨inr f g v ∈ U⟩, continuous_uliftUp.comp (isOpen_iff_continuous_mem.mp h₃)⟩)
      (TopCat.hom_ext (ContinuousMap.ext fun x =>
        congrArg (fun z => ULift.up (z ∈ U)) (cyl_zero_apply f g x)))
      (TopCat.hom_ext (ContinuousMap.ext fun x =>
        congrArg (fun z => ULift.up (z ∈ U)) (cyl_one_apply f g x)))
  have e (p : doubleCylinder f g) : (q p).down = (p ∈ U) := by
    rcases exists_point f g p with ⟨z, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (cyl_desc f g ..) z)
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (incl_desc f g ..) y)
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (inr_desc f g ..) v)
  exact isOpen_iff_continuous_mem.mpr
    ((continuous_uliftDown.comp q.hom.continuous).congr fun p => e p)

end TopCat.doubleCylinder
