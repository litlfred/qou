import Mathlib.Algebra.Group.Units.Basic

/-!
# The unit under an element of a monoid

`unitOrOne x` is the unit with value `x` when `x` is invertible, and `1` otherwise. Bean qou-6ers.
-/

set_option autoImplicit false

/-- The unit with value `x`, or `1` when `x` is not invertible. -/
noncomputable def unitOrOne {A : Type*} [Monoid A] : A → Aˣ := Function.extend Units.val id fun _ => 1

theorem unitOrOne_val {A : Type*} [Monoid A] (u : Aˣ) : unitOrOne (u : A) = u :=
  Units.val_injective.extend_apply id (fun _ => 1) u

theorem val_unitOrOne {A : Type*} [Monoid A] {x : A} (hx : IsUnit x) : (unitOrOne x : A) = x := by
  obtain ⟨u, rfl⟩ := hx
  rw [unitOrOne_val]
