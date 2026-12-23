/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel

/-!
# Alternating functions of three indices

* `QOU.Core.alternating_eq_ite`: the value on one triple gives the values on its permutations.
* `QOU.Core.cob_alternating`: the coboundary `τ i j + τ j k - τ i k` of an antisymmetric function is
  alternating.
-/

set_option autoImplicit false

namespace QOU.Core

/-- A function `F` of three indices that changes sign under the two adjacent swaps takes the value
`m = F a b c` on the cyclic rotations of `(a, b, c)` and `-m` on the other permutations. -/
theorem alternating_eq_ite {V A : Type*} [DecidableEq V] [AddCommGroup A] {F : V → V → V → A}
    (h₁ : ∀ i j k, F j i k = -F i j k) (h₂ : ∀ i j k, F i k j = -F i j k)
    {a b c : V} {m : A} (h : F a b c = m) (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) {i j k : V}
    (hi : i = a ∨ i = b ∨ i = c) (hj : j = a ∨ j = b ∨ j = c) (hk : k = a ∨ k = b ∨ k = c)
    (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) :
    F i j k = if (i = a ∧ j = b ∧ k = c) ∨ (i = b ∧ j = c ∧ k = a) ∨ (i = c ∧ j = a ∧ k = b)
      then m else -m := by
  have e₁ : F b a c = -m := by rw [h₁, h]
  have e₂ : F a c b = -m := by rw [h₂, h]
  have e₃ : F b c a = m := by rw [h₂, e₁, neg_neg]
  have e₄ : F c a b = m := by rw [h₁, e₂, neg_neg]
  have e₅ : F c b a = -m := by rw [h₁, e₃]
  rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
    rcases hk with rfl | rfl | rfl <;> first
      | exact absurd rfl ‹_›
      | simp [h, e₁, e₂, e₃, e₄, e₅, hab, hbc, hac, hab.symm, hbc.symm, hac.symm]

/-- The coboundary of an antisymmetric function has both sign rules. -/
theorem cob_alternating {V A : Type*} [AddCommGroup A] {τ : V → V → A}
    (h : ∀ i j, τ j i = -τ i j) (i j k : V) :
    τ j i + τ i k - τ j k = -(τ i j + τ j k - τ i k) ∧
      τ i k + τ k j - τ i j = -(τ i j + τ j k - τ i k) := by
  rw [h i j, h j k]; constructor <;> abel

end QOU.Core
