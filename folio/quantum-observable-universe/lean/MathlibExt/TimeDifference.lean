/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CategoricalTime
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Mon
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The time difference of a process

`T` is the time operator of a balanced category (one turn, `twist`). In a preadditive balanced
category the **time difference** `d_T P` of a process `P : X ⟶ Y` is `P ≫ T_Y - P`.

* Along composition it is linear, not a derivation (`timeDiff_comp_left`, `timeDiff_comp_right`),
  and it vanishes on every process that starts or ends at the unit (`timeDiff_from_unit`).
* Along the tensor product it obeys a Leibniz rule with two corrections, one quadratic and one from
  the meeting (`timeDiff_tensor`).
* On an algebra it is a twisted derivation exactly when the meeting is invisible to the product
  (`leibniz_iff`), in particular on every braided-commutative algebra.
* It factors through the kernel of the multiplication (`universal_comp_timeStep`).
* If `T = 1 + h D` on a commutative algebra and `h` is not a zero divisor, then `D` modulo `h` is a
  derivation, so it factors through the Kähler differentials (`rateKaehler`).
* On a braided-commutative algebra whose pairing is nondegenerate and time symmetric, `T = 1`
  (`twist_eq_id_of_timeSymmetric`).

`time_difference_statement`, `by_parts_statement` and `rate_statement` collect the items of
`prop:time-difference-calculus`, `prop:time-difference-by-parts` and `prop:time-difference-rate`.
-/

namespace MathlibExt.TimeDifference

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory CategoricalTime

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [BalancedCategory C] [Preadditive C]

/-- The time difference `d_T P` of a process: the process followed by one turn, minus the process. -/
def timeDiff {X Y : C} (P : X ⟶ Y) : X ⟶ Y := P ≫ twist Y - P

theorem timeDiff_id_comp {X Y : C} (P : X ⟶ Y) : timeDiff P = P ≫ timeDiff (𝟙 Y) := by
  simp [timeDiff, Preadditive.comp_sub]

theorem timeDiff_comp_right {X Y Z : C} (P : X ⟶ Y) (Q : Y ⟶ Z) :
    timeDiff (P ≫ Q) = P ≫ timeDiff Q := by
  simp [timeDiff, Preadditive.comp_sub]

theorem timeDiff_comp_left {X Y Z : C} (P : X ⟶ Y) (Q : Y ⟶ Z) :
    timeDiff (P ≫ Q) = timeDiff P ≫ Q := by
  simp only [timeDiff, Preadditive.sub_comp, Category.assoc, twist_naturality]

theorem timeDiff_add {X Y : C} (P Q : X ⟶ Y) : timeDiff (P + Q) = timeDiff P + timeDiff Q := by
  simp only [timeDiff, Preadditive.add_comp]; abel

/-- Nothing that starts at the vacuum has a time difference. -/
theorem timeDiff_from_unit {X : C} (x : 𝟙_ C ⟶ X) : timeDiff x = 0 := by
  rw [timeDiff, ← twist_naturality, twist_unit, Category.id_comp, sub_self]

/-- Nothing that ends at the vacuum has a time difference. -/
theorem timeDiff_to_unit {X : C} (x : X ⟶ 𝟙_ C) : timeDiff x = 0 := by
  rw [timeDiff, twist_unit, Category.comp_id, sub_self]

/-- `n` turns, expanded in differences with binomial coefficients (Newton's formula). -/
theorem turns_eq_sum (X : C) (n : ℕ) :
    (End.of (twist X)) ^ n = ∑ k ∈ Finset.range (n + 1),
      (n.choose k) • (End.of (timeDiff (𝟙 X))) ^ k := by
  have h : End.of (twist X) = End.of (timeDiff (𝟙 X)) + 1 := by
    apply End.ext
    show twist X = timeDiff (𝟙 X) + 𝟙 X
    simp [timeDiff]
  rw [h, (Commute.one_right _).add_pow]
  simp [nsmul_eq_mul, Nat.cast_comm]

section Tensor

variable [MonoidalPreadditive C]

omit [BraidedCategory C] [BalancedCategory C] in
theorem tensor_neg' {X X' Y Y' : C} (P : X ⟶ X') (Q : Y ⟶ Y') : P ⊗ₘ (-Q) = -(P ⊗ₘ Q) := by
  rw [eq_neg_iff_add_eq_zero, ← MonoidalPreadditive.tensor_add, neg_add_cancel,
    MonoidalPreadditive.tensor_zero]

omit [BraidedCategory C] [BalancedCategory C] in
theorem neg_tensor' {X X' Y Y' : C} (P : X ⟶ X') (Q : Y ⟶ Y') : (-P) ⊗ₘ Q = -(P ⊗ₘ Q) := by
  rw [eq_neg_iff_add_eq_zero, ← MonoidalPreadditive.add_tensor, neg_add_cancel,
    MonoidalPreadditive.zero_tensor]

/-- **Leibniz rule for processes side by side.** Two corrections appear: the product of the two
differences, and the difference made by the meeting. -/
theorem timeDiff_tensor {X X' Y Y' : C} (P : X ⟶ X') (Q : Y ⟶ Y') :
    timeDiff (P ⊗ₘ Q) = (timeDiff P ⊗ₘ Q) + (P ⊗ₘ timeDiff Q) + (timeDiff P ⊗ₘ timeDiff Q)
      + ((P ≫ twist X') ⊗ₘ (Q ≫ twist Y')) ≫ (meeting X' Y' - 𝟙 _) := by
  have e : (P ⊗ₘ Q) ≫ twist (X' ⊗ Y')
      = ((P ≫ twist X') ⊗ₘ (Q ≫ twist Y')) ≫ meeting X' Y' := by
    rw [twist_pair, ← meeting_naturality, tensorHom_comp_tensorHom_assoc]
  rw [timeDiff, e, Preadditive.comp_sub, Category.comp_id]
  simp only [timeDiff, sub_eq_add_neg, MonoidalPreadditive.tensor_add,
    MonoidalPreadditive.add_tensor, tensor_neg', neg_tensor']
  abel

/-- With no meeting time and one of the two processes unchanged by time, what is left is the
ordinary rule on the other. -/
theorem timeDiff_tensor_of_meeting_trivial {X X' Y Y' : C} (P : X ⟶ X') (Q : Y ⟶ Y')
    (h : meeting X' Y' = 𝟙 _) :
    timeDiff (P ⊗ₘ Q) = (timeDiff P ⊗ₘ Q) + ((P ≫ twist X') ⊗ₘ timeDiff Q) := by
  rw [timeDiff_tensor, h, sub_self, Limits.comp_zero, add_zero]
  simp only [timeDiff, sub_eq_add_neg, MonoidalPreadditive.tensor_add,
    MonoidalPreadditive.add_tensor, tensor_neg', neg_tensor']
  abel

end Tensor

section Algebra

variable {A : C} (m : A ⊗ A ⟶ A)

omit [Preadditive C] in
/-- `T` respects a product exactly when the product does not see the meeting. -/
theorem twist_mul_iff :
    m ≫ twist A = (twist A ⊗ₘ twist A) ≫ m ↔ meeting A A ≫ m = m := by
  rw [← twist_naturality, twist_pair, ← meeting_naturality, Category.assoc, cancel_epi]

omit [Preadditive C] [BalancedCategory C] in
/-- A braided-commutative product does not see the meeting. -/
theorem meeting_comp_of_comm (h : (β_ A A).hom ≫ m = m) : meeting A A ≫ m = m := by
  rw [meeting, Category.assoc, h, h]

/-- **Twisted Leibniz rule.** For a product and a turn, the time difference is a twisted
derivation if and only if the product does not see the meeting. -/
theorem leibniz_iff [MonoidalPreadditive C] :
    m ≫ timeDiff (𝟙 A) = (timeDiff (𝟙 A) ⊗ₘ 𝟙 A) ≫ m + (twist A ⊗ₘ timeDiff (𝟙 A)) ≫ m
      ↔ meeting A A ≫ m = m := by
  rw [← twist_mul_iff, ← sub_eq_zero, ← sub_eq_zero (a := m ≫ twist A)]
  refine Eq.congr ?_ rfl
  simp only [timeDiff, Category.id_comp, sub_eq_add_neg, MonoidalPreadditive.tensor_add,
    MonoidalPreadditive.add_tensor, tensor_neg', neg_tensor', Preadditive.add_comp,
    Preadditive.comp_add, Preadditive.neg_comp, Preadditive.comp_neg, Category.comp_id,
    id_tensorHom_id, Category.id_comp]
  abel

/-- The same rule with the turn on the other factor, the form used for the Reeb step. -/
theorem leibniz_right [MonoidalPreadditive C] (h : meeting A A ≫ m = m) :
    m ≫ timeDiff (𝟙 A)
      = (timeDiff (𝟙 A) ⊗ₘ twist A) ≫ m + (𝟙 A ⊗ₘ timeDiff (𝟙 A)) ≫ m := by
  rw [(leibniz_iff m).2 h]
  simp only [timeDiff, Category.id_comp, sub_eq_add_neg, MonoidalPreadditive.tensor_add,
    MonoidalPreadditive.add_tensor, tensor_neg', neg_tensor', Preadditive.add_comp,
    Preadditive.neg_comp]
  abel

/-- The rule for two generalised elements `a : X ⟶ A` and `b : Y ⟶ A`. -/
theorem leibniz_elements [MonoidalPreadditive C] (h : meeting A A ≫ m = m) {X Y : C}
    (a : X ⟶ A) (b : Y ⟶ A) :
    timeDiff ((a ⊗ₘ b) ≫ m)
      = (timeDiff a ⊗ₘ b) ≫ m + ((a ≫ twist A) ⊗ₘ timeDiff b) ≫ m := by
  rw [timeDiff_comp_right, timeDiff_id_comp m, (leibniz_iff m).2 h, Preadditive.comp_add]
  rw [tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc, ← timeDiff_id_comp,
    ← timeDiff_id_comp, Category.comp_id]

/-- The universal difference `a ↦ a ⊗ 1 - 1 ⊗ a`. -/
def universal (e : 𝟙_ C ⟶ A) : A ⟶ A ⊗ A := (ρ_ A).inv ≫ A ◁ e - (λ_ A).inv ≫ e ▷ A

omit [BraidedCategory C] [BalancedCategory C] in
/-- It lands in the kernel of the product. -/
theorem universal_comp_mul (e : 𝟙_ C ⟶ A) (hr : A ◁ e ≫ m = (ρ_ A).hom)
    (hl : e ▷ A ≫ m = (λ_ A).hom) : universal e ≫ m = 0 := by
  simp [universal, Preadditive.sub_comp, hr, hl]

/-- **The time difference is read off the kernel of the product**: turn the first factor, then
multiply. No commutativity is used. -/
theorem universal_comp_timeStep (e : 𝟙_ C ⟶ A) (hr : A ◁ e ≫ m = (ρ_ A).hom)
    (hl : e ▷ A ≫ m = (λ_ A).hom) :
    universal e ≫ twist A ▷ A ≫ m = timeDiff (𝟙 A) := by
  have h1 : (ρ_ A).inv ≫ A ◁ e ≫ twist A ▷ A ≫ m = twist A := by
    rw [whisker_exchange_assoc, hr, rightUnitor_naturality, Iso.inv_hom_id_assoc]
  have h2 : (λ_ A).inv ≫ e ▷ A ≫ twist A ▷ A ≫ m = 𝟙 A := by
    rw [← comp_whiskerRight_assoc, ← twist_naturality, twist_unit, Category.id_comp, hl,
      Iso.inv_hom_id]
  rw [universal, Preadditive.sub_comp, Category.assoc, Category.assoc, h1, h2, timeDiff,
    Category.id_comp]

end Algebra

section Pairing

variable {A : C} (k : A ⊗ A ⟶ 𝟙_ C)

omit [Preadditive C] in
/-- A pairing that does not see the meeting is invariant under `T` on both sides. -/
theorem pairing_invariant (h : meeting A A ≫ k = k) : (twist A ⊗ₘ twist A) ≫ k = k := by
  have e := twist_naturality k
  rw [twist_unit, Category.comp_id, twist_pair, ← meeting_naturality, Category.assoc, h] at e
  exact e

omit [Preadditive C] in
/-- **No time on a commutative algebra with a time-symmetric pairing.** `hs` says that exchanging
the two factors costs one turn, `hc` that the pairing is symmetric for the braiding, and `hn` that
it is nondegenerate. Then the turn is the identity. -/
theorem twist_eq_id_of_timeSymmetric (hc : (β_ A A).hom ≫ k = k)
    (hs : twist A ▷ A ≫ (β_ A A).hom ≫ k = k)
    (hn : ∀ f g : A ⟶ A, f ▷ A ≫ k = g ▷ A ≫ k → f = g) : twist A = 𝟙 A :=
  hn _ _ (by rw [hc] at hs; rw [hs]; simp)

omit [Preadditive C] in
/-- With a nondegenerate time-symmetric pairing, the turn is the identity exactly when the pairing
is symmetric for the braiding. So time on `A` is seen only when the pairing is not symmetric. -/
theorem twist_eq_id_iff (hs : twist A ▷ A ≫ (β_ A A).hom ≫ k = k)
    (hn : ∀ f g : A ⟶ A, f ▷ A ≫ k = g ▷ A ≫ k → f = g) :
    twist A = 𝟙 A ↔ (β_ A A).hom ≫ k = k :=
  ⟨fun h => by simpa [h] using hs, fun hc => twist_eq_id_of_timeSymmetric k hc hs hn⟩

/-- **Summation by parts.** If the turn moves across the pairing, so does the difference. -/
theorem timeDiff_adjoint [MonoidalPreadditive C]
    (hm : twist A ▷ A ≫ k = A ◁ twist A ≫ k) :
    timeDiff (𝟙 A) ▷ A ≫ k = A ◁ timeDiff (𝟙 A) ≫ k := by
  simp only [timeDiff, Category.id_comp, sub_eq_add_neg, MonoidalPreadditive.add_whiskerRight,
    MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp, hm]
  congr 1
  simp only [← tensorHom_id, ← id_tensorHom, neg_tensor', tensor_neg']

omit [BraidedCategory C] [BalancedCategory C] in
/-- **Integration by parts for a step `φ` that preserves the pairing**, such as the Reeb step:
the difference changes sign when it moves across. Compare `timeDiff_adjoint`, where it does not. -/
theorem step_by_parts [MonoidalPreadditive C] (φ : A ⟶ A) (h : (φ ⊗ₘ φ) ≫ k = k) :
    ((φ - 𝟙 A) ⊗ₘ φ) ≫ k = -((𝟙 A ⊗ₘ (φ - 𝟙 A)) ≫ k) := by
  simp only [sub_eq_add_neg, MonoidalPreadditive.add_tensor, MonoidalPreadditive.tensor_add,
    tensor_neg', neg_tensor', Preadditive.add_comp, Preadditive.neg_comp, h]
  simp

/-- An integral `A ⟶ 𝟙` vanishes on every time difference. -/
theorem timeDiff_comp_integral (I : A ⟶ 𝟙_ C) : timeDiff (𝟙 A) ≫ I = 0 := by
  rw [← timeDiff_comp_left, timeDiff_to_unit]

omit [Preadditive C] in
/-- Without time symmetry, moving the turn across the pairing still gives period two. -/
theorem twist_sq_of_comm (hc : (β_ A A).hom ≫ k = k)
    (hm : twist A ▷ A ≫ k = A ◁ twist A ≫ k)
    (hn : ∀ f g : A ⟶ A, f ▷ A ≫ k = g ▷ A ≫ k → f = g) : twist A ≫ twist A = 𝟙 A := by
  apply hn
  have h := pairing_invariant k (by rw [meeting, Category.assoc, hc, hc])
  rw [comp_whiskerRight, Category.assoc, hm, ← Category.assoc, ← tensorHom_def, h]
  simp

end Pairing

section FirstOrder

variable {R : Type*} [CommRing R] [Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]

omit [BraidedCategory C] [BalancedCategory C] in
theorem tensor_smul' (r : R) {X X' Y Y' : C} (P : X ⟶ X') (Q : Y ⟶ Y') :
    P ⊗ₘ (r • Q) = r • (P ⊗ₘ Q) := by
  simp [tensorHom_def]

omit [BraidedCategory C] [BalancedCategory C] in
theorem smul_tensor' (r : R) {X X' Y Y' : C} (P : X ⟶ X') (Q : Y ⟶ Y') :
    (r • P) ⊗ₘ Q = r • (P ⊗ₘ Q) := by
  simp [tensorHom_def]

/-- **First order in the step.** If the turns of `X` and `Y` and their meeting are `1 + h a`,
`1 + h b` and `1 + h t`, then the turn of the pair is `1 + h (a ⊗ 1 + 1 ⊗ b + t)` up to `h ^ 2`.
The rate is additive up to the meeting rate `t`. -/
theorem twist_pair_first_order (h : R) {X Y : C} (a : X ⟶ X) (b : Y ⟶ Y) (t : X ⊗ Y ⟶ X ⊗ Y)
    (ha : twist X = 𝟙 X + h • a) (hb : twist Y = 𝟙 Y + h • b)
    (ht : meeting X Y = 𝟙 _ + h • t) :
    twist (X ⊗ Y) = 𝟙 _ + h • (a ▷ Y + X ◁ b + t)
      + (h * h) • (t ≫ (a ▷ Y + X ◁ b) + (𝟙 _ + h • t) ≫ (a ⊗ₘ b)) := by
  rw [twist_pair, ha, hb, ht]
  simp only [MonoidalPreadditive.tensor_add, MonoidalPreadditive.add_tensor,
    tensor_smul', smul_tensor', Preadditive.add_comp,
    Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id, tensorHom_id,
    id_tensorHom, MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight,
    id_whiskerRight, smul_add, smul_smul, mul_assoc]
  abel

end FirstOrder

/-! ### The statements of the paper -/

section Statements

variable [MonoidalPreadditive C]

/-- All items of `prop:time-difference-calculus`. -/
theorem time_difference_statement {A : C} (m : A ⊗ A ⟶ A) (e : 𝟙_ C ⟶ A)
    (hr : A ◁ e ≫ m = (ρ_ A).hom) (hl : e ▷ A ≫ m = (λ_ A).hom) :
    (∀ {X Y Z : C} (P : X ⟶ Y) (Q : Y ⟶ Z),
      timeDiff (P ≫ Q) = timeDiff P ≫ Q ∧ timeDiff (P ≫ Q) = P ≫ timeDiff Q) ∧
    (∀ {X : C}, (∀ x : 𝟙_ C ⟶ X, timeDiff x = 0) ∧ ∀ x : X ⟶ 𝟙_ C, timeDiff x = 0) ∧
    (∀ {X X' Y Y' : C} (P : X ⟶ X') (Q : Y ⟶ Y'),
      timeDiff (P ⊗ₘ Q) = (timeDiff P ⊗ₘ Q) + (P ⊗ₘ timeDiff Q) + (timeDiff P ⊗ₘ timeDiff Q)
        + ((P ≫ twist X') ⊗ₘ (Q ≫ twist Y')) ≫ (meeting X' Y' - 𝟙 _)) ∧
    ((∀ {X Y : C} (a : X ⟶ A) (b : Y ⟶ A), timeDiff ((a ⊗ₘ b) ≫ m)
        = (timeDiff a ⊗ₘ b) ≫ m + ((a ≫ twist A) ⊗ₘ timeDiff b) ≫ m)
      ↔ meeting A A ≫ m = m) ∧
    ((β_ A A).hom ≫ m = m → meeting A A ≫ m = m) ∧
    (universal e ≫ m = 0 ∧ universal e ≫ twist A ▷ A ≫ m = timeDiff (𝟙 A)) := by
  refine ⟨fun P Q => ⟨timeDiff_comp_left P Q, timeDiff_comp_right P Q⟩,
    ⟨timeDiff_from_unit, timeDiff_to_unit⟩, timeDiff_tensor, ⟨fun h => ?_, fun h _ _ a b =>
      leibniz_elements m h a b⟩, meeting_comp_of_comm m,
    universal_comp_mul m e hr hl, universal_comp_timeStep m e hr hl⟩
  rw [← leibniz_iff]
  have h1 := h (𝟙 A) (𝟙 A)
  rwa [id_tensorHom_id, Category.id_comp, Category.id_comp, timeDiff_id_comp m] at h1

/-- All items of `prop:time-difference-by-parts`. -/
theorem by_parts_statement {A : C} (k : A ⊗ A ⟶ 𝟙_ C) :
    (∀ I : A ⟶ 𝟙_ C, timeDiff (𝟙 A) ≫ I = 0) ∧
    (twist A ▷ A ≫ k = A ◁ twist A ≫ k →
      timeDiff (𝟙 A) ▷ A ≫ k = A ◁ timeDiff (𝟙 A) ≫ k) ∧
    (∀ φ : A ⟶ A, (φ ⊗ₘ φ) ≫ k = k →
      ((φ - 𝟙 A) ⊗ₘ φ) ≫ k = -((𝟙 A ⊗ₘ (φ - 𝟙 A)) ≫ k)) ∧
    ((∀ f g : A ⟶ A, f ▷ A ≫ k = g ▷ A ≫ k → f = g) →
      twist A ▷ A ≫ (β_ A A).hom ≫ k = k →
      (timeDiff (𝟙 A) = 0 ↔ (β_ A A).hom ≫ k = k)) := by
  refine ⟨timeDiff_comp_integral, timeDiff_adjoint k, step_by_parts k, fun hn hs => ?_⟩
  rw [timeDiff, Category.id_comp, sub_eq_zero]
  exact twist_eq_id_iff k hs hn

end Statements

/-! ### Kähler differentials -/

section Kaehler

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- If `σ = 1 + h D` respects products and `h` is not a zero divisor, then
`D (a b) = D a b + a D b + h D a D b`. -/
theorem rate_mul (σ : A →ₐ[R] A) (h : A) (hh : h ∈ nonZeroDivisors A) (D : A →ₗ[R] A)
    (hD : ∀ a, σ a = a + h * D a) (a b : A) :
    D (a * b) = D a * b + a * D b + h * (D a * D b) := by
  have e := map_mul σ a b
  rw [hD, hD, hD] at e
  refine (mul_cancel_left_mem_nonZeroDivisors hh).1 ?_
  linear_combination e

/-- The rate modulo `h`, as a derivation. -/
noncomputable def rateDerivation (σ : A →ₐ[R] A) (h : A) (hh : h ∈ nonZeroDivisors A)
    (D : A →ₗ[R] A) (hD : ∀ a, σ a = a + h * D a) :
    Derivation R A (A ⧸ Ideal.span {h}) :=
  Derivation.mk' ((Ideal.Quotient.mkₐ R (Ideal.span {h})).toLinearMap ∘ₗ D) fun a b => by
    have hz : Ideal.Quotient.mk (Ideal.span {h}) h = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton_self h)
    show Ideal.Quotient.mk _ (D (a * b)) = a • Ideal.Quotient.mk _ (D b)
      + b • Ideal.Quotient.mk _ (D a)
    rw [rate_mul σ h hh D hD, Algebra.smul_def, Algebra.smul_def]
    simp only [map_add, map_mul, hz, Ideal.Quotient.algebraMap_eq]
    ring

/-- **The first-order time difference is a map out of the Kähler differentials.** -/
noncomputable def rateKaehler (σ : A →ₐ[R] A) (h : A) (hh : h ∈ nonZeroDivisors A)
    (D : A →ₗ[R] A) (hD : ∀ a, σ a = a + h * D a) :
    Ω[A⁄R] →ₗ[A] A ⧸ Ideal.span {h} :=
  (rateDerivation σ h hh D hD).liftKaehlerDifferential

theorem rateKaehler_D (σ : A →ₐ[R] A) (h : A) (hh : h ∈ nonZeroDivisors A)
    (D : A →ₗ[R] A) (hD : ∀ a, σ a = a + h * D a) (a : A) :
    rateKaehler σ h hh D hD (KaehlerDifferential.D R A a) = Ideal.Quotient.mk _ (D a) :=
  Derivation.liftKaehlerDifferential_comp_D _ _

/-- **Example: the `q`-shift.** On polynomials let `σ` send `X` to `q X`, and let `q - 1` be a
non zero divisor. The rate sends `X ^ n` to `[n] X ^ n`, where `[n] = 1 + q + ⋯ + q ^ (n - 1)`. -/
theorem shift_rate (q : R) (n : ℕ) :
    (Polynomial.aeval (Polynomial.C q * Polynomial.X) : Polynomial R →ₐ[R] Polynomial R)
        (Polynomial.X ^ n)
      = Polynomial.X ^ n + Polynomial.C (q - 1)
          * (Polynomial.C (∑ i ∈ Finset.range n, q ^ i) * Polynomial.X ^ n) := by
  rw [map_pow, Polynomial.aeval_X, mul_pow, ← mul_assoc, ← Polynomial.C_mul, mul_geom_sum,
    ← Polynomial.C_pow, Polynomial.C_sub, Polynomial.C_1]
  ring

/-- All items of `prop:time-difference-rate`. -/
theorem rate_statement (σ : A →ₐ[R] A) (h : A) (hh : h ∈ nonZeroDivisors A)
    (D : A →ₗ[R] A) (hD : ∀ a, σ a = a + h * D a) :
    (∀ a b, D (a * b) = D a * b + a * D b + h * (D a * D b)) ∧
    ∃! f : Ω[A⁄R] →ₗ[A] A ⧸ Ideal.span {h},
      ∀ a, f (KaehlerDifferential.D R A a) = Ideal.Quotient.mk _ (D a) := by
  refine ⟨rate_mul σ h hh D hD, rateKaehler σ h hh D hD, rateKaehler_D σ h hh D hD, ?_⟩
  intro g hg
  apply Derivation.liftKaehlerDifferential_unique
  ext a
  exact (hg a).trans (rateKaehler_D σ h hh D hD a).symm

end Kaehler

end MathlibExt.TimeDifference
