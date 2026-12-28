import QOU.PreTranscription.T2VacuumRing
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.LinearAlgebra.BilinearMap

/-!
# The hom-groups are modules over the vacuum ring, and composition is bilinear

`vacuum_ring_every_item`: let `C` be a preadditive monoidal category in which `⊗` is additive in each variable. Then
`End 𝟙` is a commutative ring, the action of closed diagrams makes every hom-group a module over it, and composition
is bilinear over it.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.VacuumRingModule

open CategoryTheory MonoidalCategory MathlibExt QOU.PreTranscription.T0VacuumScalars QOU.PreTranscription.T2VacuumRing

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C] [MonoidalPreadditive C]

/-- The hom-group `X ⟶ Y` as a module over the vacuum ring. -/
@[reducible] def homModule (X Y : C) : Module (End (𝟙_ C)) (X ⟶ Y) where
  smul s f := scalarSMul s f
  one_smul f := unit_endomorphisms_commute_and_act.2.2.1 f
  mul_smul s t f := by
    show scalarSMul (s * t) f = scalarSMul s (scalarSMul t f)
    rw [unit_endomorphisms_commute_and_act.2.2.2.1, mul_comm]; rfl
  smul_zero s := vacuum_ring_and_hom_action.2.2.2.2 s
  smul_add s f g := vacuum_ring_and_hom_action.2.2.1 s f g
  add_smul s t f := vacuum_ring_and_hom_action.2.1 s t f
  zero_smul f := vacuum_ring_and_hom_action.2.2.2.1 f

/-- **The vacuum ring, every item.** `End 𝟙` is commutative; its action on morphisms is additive in both arguments; it
makes each hom-group a module; and composition is bilinear. -/
theorem vacuum_ring_every_item :
    (∀ a b : End (𝟙_ C), a * b = b * a) ∧
    (∀ (s t : End (𝟙_ C)) {X Y : C} (f g : X ⟶ Y), scalarSMul (s + t) f = scalarSMul s f + scalarSMul t f ∧
      scalarSMul s (f + g) = scalarSMul s f + scalarSMul s g) ∧
    ∃ M : ∀ X Y : C, Module (End (𝟙_ C)) (X ⟶ Y), (∀ (X Y : C) (s : End (𝟙_ C)) (f : X ⟶ Y), (M X Y).smul s f = scalarSMul s f) ∧
      ∀ X Y Z : C, letI := M X Y; letI := M Y Z; letI := M X Z
        ∃ B : (X ⟶ Y) →ₗ[End (𝟙_ C)] (Y ⟶ Z) →ₗ[End (𝟙_ C)] (X ⟶ Z), ∀ f g, B f g = f ≫ g := by
  refine ⟨vacuum_ring_and_hom_action.1, fun s t X Y f g => ⟨vacuum_ring_and_hom_action.2.1 s t f,
    vacuum_ring_and_hom_action.2.2.1 s f g⟩, homModule, fun _ _ _ _ => rfl, fun X Y Z => ?_⟩
  letI := homModule X Y
  letI := homModule Y Z
  letI := homModule X Z
  exact ⟨LinearMap.mk₂ (End (𝟙_ C)) (fun f g => f ≫ g) (fun _ _ _ => Preadditive.add_comp _ _ _ _ _ _)
    (fun s f g => (unit_endomorphisms_commute_and_act.2.2.2.2.1 s f g).1) (fun _ _ _ => Preadditive.comp_add _ _ _ _ _ _)
    (fun s f g => (unit_endomorphisms_commute_and_act.2.2.2.2.1 s f g).2), fun _ _ => rfl⟩

end QOU.BraidKnotOctonion.VacuumRingModule
