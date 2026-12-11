import Mathlib.CategoryTheory.Monoidal.Preadditive
import QOU.PreTranscription.T0VacuumScalars

/-!
# Stage `T2`: the closed diagrams of a preadditive monoidal category form a commutative ring

`vacuum_ring_and_hom_action`: when `C` is preadditive and `⊗` is additive in each variable
(`MonoidalPreadditive`), the commutative monoid `End (𝟙_ C)` of
`QOU.PreTranscription.T0VacuumScalars` is a commutative ring (`MathlibExt.endUnitCommRing`), and
the action `scalarSMul` of closed diagrams on `X ⟶ Y` is additive in both arguments, so with
`unit_endomorphisms_commute_and_act` every hom-group is a module over that ring, compatibly with
composition.

Stage `T2` (preadditive, no modules of a ground ring, no matrices, no fields), no `classical`, no
`sorry`, no axioms.

## References

* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015, §2.10,
  §4.2.
* [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. XIV.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2VacuumRing

open CategoryTheory MonoidalCategory MathlibExt QOU.PreTranscription.T0VacuumScalars

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
  [MonoidalPreadditive C]

/-- **The vacuum ring.**  Multiplication in the endomorphism ring `End (𝟙_ C)` is commutative,
and the action of a closed diagram on `X ⟶ Y` is biadditive. -/
theorem vacuum_ring_and_hom_action :
    (∀ a b : End (𝟙_ C), a * b = b * a) ∧
    (∀ (s t : 𝟙_ C ⟶ 𝟙_ C) {X Y : C} (f : X ⟶ Y),
      scalarSMul (s + t) f = scalarSMul s f + scalarSMul t f) ∧
    (∀ (s : 𝟙_ C ⟶ 𝟙_ C) {X Y : C} (f g : X ⟶ Y),
      scalarSMul s (f + g) = scalarSMul s f + scalarSMul s g) ∧
    (∀ {X Y : C} (f : X ⟶ Y), scalarSMul (0 : 𝟙_ C ⟶ 𝟙_ C) f = 0) ∧
    (∀ (s : 𝟙_ C ⟶ 𝟙_ C) {X Y : C}, scalarSMul s (0 : X ⟶ Y) = 0) := by
  refine ⟨fun a b => mul_comm a b, ?_, ?_, ?_, ?_⟩
  · intro s t X Y f
    simp [scalarSMul, MonoidalPreadditive.add_whiskerRight]
  · intro s X Y f g
    simp [scalarSMul]
  · intro X Y f
    simp [scalarSMul]
  · intro s X Y
    simp [scalarSMul]

end QOU.PreTranscription.T2VacuumRing
