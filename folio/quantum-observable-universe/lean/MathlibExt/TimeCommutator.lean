/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TimeDifference

/-!
# The commutator of time with multiplication

For a product `m : A ⊗ A ⟶ A` and a generalised element `a : X ⟶ A`, the **time commutator**
`timeComm m a : X ⊗ A ⟶ A` is `T (a b) - a T(b)`: multiply and turn, minus turn and multiply.

* `timeDiff_mul`: the time difference of a product is `[T, a] b + a d_T b`. Nothing is assumed
  about the product.
* `timeComm_mul`: for an associative product, `a ↦ [T, a]` is a derivation,
  `[T, ab] = [T, a] b + a [T, b]`.
* `mul_comp_twist`: `T (a b)` is the product of `T a` and `T b` taken after one meeting.
* `timeComm_eq_iff`: `[T, a] b = d_T(a) T(b)` for all `a` exactly when the product does not see
  the meeting. Then `timeDiff_mul` is the Leibniz rule with the turn on the second
  factor (`timeDiff_mul_of_meeting`).

`commutator_statement` collects the items of `prop:time-commutator`.
-/

namespace MathlibExt.TimeDifference

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory CategoricalTime

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [BalancedCategory C]

/-- One turn of a product is the product of the turned factors, taken after they have met. -/
theorem mul_comp_twist {A : C} (m : A ⊗ A ⟶ A) {X Y : C} (a : X ⟶ A) (b : Y ⟶ A) :
    ((a ⊗ₘ b) ≫ m) ≫ twist A = ((a ≫ twist A) ⊗ₘ (b ≫ twist A)) ≫ meeting A A ≫ m := by
  rw [Category.assoc, ← twist_naturality, twist_pair, ← meeting_naturality, Category.assoc,
    tensorHom_comp_tensorHom_assoc]

variable [Preadditive C]

/-- The commutator of time with multiplication by `a`: the map `b ↦ T (a b) - a T(b)`. -/
def timeComm {A : C} (m : A ⊗ A ⟶ A) {X : C} (a : X ⟶ A) : X ⊗ A ⟶ A :=
  (a ▷ A ≫ m) ≫ twist A - X ◁ twist A ≫ a ▷ A ≫ m

omit [BraidedCategory C] [BalancedCategory C] in
theorem whiskerLeft_neg' [MonoidalPreadditive C] (X : C) {Y Y' : C} (Q : Y ⟶ Y') :
    X ◁ (-Q) = -(X ◁ Q) := by
  rw [← id_tensorHom, tensor_neg', id_tensorHom]

/-- **Product rule with no condition on the product**: `d_T (a b) = [T, a] b + a d_T b`. -/
theorem timeDiff_mul [MonoidalPreadditive C] {A : C} (m : A ⊗ A ⟶ A) {X Y : C}
    (a : X ⟶ A) (b : Y ⟶ A) :
    timeDiff ((a ⊗ₘ b) ≫ m) = X ◁ b ≫ timeComm m a + (a ⊗ₘ timeDiff b) ≫ m := by
  simp only [timeDiff, timeComm, tensorHom_def', sub_eq_add_neg, Preadditive.comp_add,
    Preadditive.comp_neg, MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp,
    whiskerLeft_neg', Preadditive.neg_comp, whiskerLeft_comp, Category.assoc]
  abel

/-- **The commutator with time is a derivation** of an associative product:
`[T, ab] = a [T, b] + [T, a] b`, as maps `(X ⊗ Y) ⊗ A ⟶ A`. -/
theorem timeComm_mul [MonoidalPreadditive C] {A : C} (m : A ⊗ A ⟶ A)
    (hm : m ▷ A ≫ m = (α_ A A A).hom ≫ A ◁ m ≫ m) {X Y : C} (a : X ⟶ A) (b : Y ⟶ A) :
    timeComm m ((a ⊗ₘ b) ≫ m)
      = (α_ X Y A).hom ≫ X ◁ (b ▷ A ≫ m) ≫ timeComm m a
        + (α_ X Y A).hom ≫ X ◁ timeComm m b ≫ a ▷ A ≫ m := by
  have key : ((a ⊗ₘ b) ≫ m) ▷ A ≫ m = (α_ X Y A).hom ≫ X ◁ (b ▷ A ≫ m) ≫ a ▷ A ≫ m := by
    rw [comp_whiskerRight, Category.assoc, hm, tensorHom_def', comp_whiskerRight]
    simp only [Category.assoc, whiskerLeft_comp, associator_naturality_left_assoc,
      associator_naturality_middle_assoc, whisker_exchange_assoc]
  have key2 : (X ⊗ Y) ◁ twist A ≫ (α_ X Y A).hom = (α_ X Y A).hom ≫ X ◁ Y ◁ twist A := by
    simp
  rw [timeComm, key, reassoc_of% key2]
  simp only [timeComm, sub_eq_add_neg, Preadditive.comp_add, Preadditive.comp_neg,
    MonoidalPreadditive.whiskerLeft_add, whiskerLeft_neg',
    Preadditive.add_comp, Preadditive.neg_comp, whiskerLeft_comp, Category.assoc]
  abel

/-- The commutator is `d_T(a) T(b)` for every `a` exactly when the product does not see the
meeting. -/
theorem timeComm_eq_iff [MonoidalPreadditive C] {A : C} (m : A ⊗ A ⟶ A) :
    (∀ {X : C} (a : X ⟶ A), timeComm m a = (timeDiff a ⊗ₘ twist A) ≫ m)
      ↔ meeting A A ≫ m = m := by
  have e : ∀ {X : C} (a : X ⟶ A), (timeDiff a ⊗ₘ twist A) ≫ m
      = ((a ≫ twist A) ⊗ₘ twist A) ≫ m - X ◁ twist A ≫ a ▷ A ≫ m := by
    intro X a
    simp only [timeDiff, sub_eq_add_neg, MonoidalPreadditive.add_tensor, neg_tensor',
      Preadditive.add_comp, Preadditive.neg_comp]
    rw [tensorHom_def' a, Category.assoc]
  rw [← twist_mul_iff]
  constructor
  · intro h
    have h1 := h (𝟙 A)
    rw [e, timeComm, sub_left_inj] at h1
    simpa using h1
  · intro h X a
    rw [e, timeComm, sub_left_inj, Category.assoc, h, ← tensorHom_id,
      tensorHom_comp_tensorHom_assoc, Category.id_comp]

/-- When the product does not see the meeting, the product rule is the Leibniz rule with the turn
on the second factor. -/
theorem timeDiff_mul_of_meeting [MonoidalPreadditive C] {A : C} (m : A ⊗ A ⟶ A)
    (h : meeting A A ≫ m = m) {X Y : C} (a : X ⟶ A) (b : Y ⟶ A) :
    timeDiff ((a ⊗ₘ b) ≫ m)
      = (timeDiff a ⊗ₘ (b ≫ twist A)) ≫ m + (a ⊗ₘ timeDiff b) ≫ m := by
  rw [timeDiff_mul, (timeComm_eq_iff m).2 h, ← id_tensorHom, tensorHom_comp_tensorHom_assoc,
    Category.id_comp]

/-- All items of `prop:time-commutator`. -/
theorem commutator_statement [MonoidalPreadditive C] {A : C} (m : A ⊗ A ⟶ A) :
    (∀ {X Y : C} (a : X ⟶ A) (b : Y ⟶ A),
      timeDiff ((a ⊗ₘ b) ≫ m) = X ◁ b ≫ timeComm m a + (a ⊗ₘ timeDiff b) ≫ m) ∧
    (m ▷ A ≫ m = (α_ A A A).hom ≫ A ◁ m ≫ m → ∀ {X Y : C} (a : X ⟶ A) (b : Y ⟶ A),
      timeComm m ((a ⊗ₘ b) ≫ m)
        = (α_ X Y A).hom ≫ X ◁ (b ▷ A ≫ m) ≫ timeComm m a
          + (α_ X Y A).hom ≫ X ◁ timeComm m b ≫ a ▷ A ≫ m) ∧
    (∀ {X Y : C} (a : X ⟶ A) (b : Y ⟶ A), ((a ⊗ₘ b) ≫ m) ≫ twist A
      = ((a ≫ twist A) ⊗ₘ (b ≫ twist A)) ≫ meeting A A ≫ m) ∧
    ((∀ {X : C} (a : X ⟶ A), timeComm m a = (timeDiff a ⊗ₘ twist A) ≫ m)
      ↔ meeting A A ≫ m = m) ∧
    (meeting A A ≫ m = m → ∀ {X Y : C} (a : X ⟶ A) (b : Y ⟶ A), timeDiff ((a ⊗ₘ b) ≫ m)
      = (timeDiff a ⊗ₘ (b ≫ twist A)) ≫ m + (a ⊗ₘ timeDiff b) ≫ m) :=
  ⟨timeDiff_mul m, fun hm _ _ => timeComm_mul m hm, mul_comp_twist m, timeComm_eq_iff m,
    fun h _ _ => timeDiff_mul_of_meeting m h⟩

end MathlibExt.TimeDifference
