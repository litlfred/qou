import Mathlib.Order.Monotone.Basic
import Mathlib.Data.Set.Basic

/-!
# The limit of a sequence of maps that becomes constant on each set of an exhaustion

`K 0 ⊆ K 1 ⊆ …` cover `α`, and the step from `u j` to `u (j + 1)` changes nothing on `K j`. Then one
map `v` agrees with `u j` on `K j`, for every `j`. No topology is used.
-/

set_option autoImplicit false

namespace StableSequence

variable {α β : Type*} {K : ℕ → Set α}

theorem eq_add {u : ℕ → α → β} (hK : Monotone K) (hu : ∀ j, ∀ x ∈ K j, u (j + 1) x = u j x)
    (j i : ℕ) {x : α} (hx : x ∈ K j) : u (j + i) x = u j x := by
  induction i with
  | zero => rfl
  | succ i ih => rw [← ih]; exact hu (j + i) x (hK (Nat.le_add_right j i) hx)

/-- A sequence of maps that is stable on an exhaustion has a limit, equal to `u j` on `K j`. -/
theorem exists_eq (hK : Monotone K) (hcov : ∀ x, ∃ n, x ∈ K n) (u : ℕ → α → β)
    (hu : ∀ j, ∀ x ∈ K j, u (j + 1) x = u j x) : ∃ v : α → β, ∀ j, ∀ x ∈ K j, v x = u j x := by
  choose N hN using hcov
  refine ⟨fun x => u (N x) x, fun j x hx => ?_⟩
  change u (N x) x = u j x
  rw [← eq_add hK hu (N x) j (hN x), ← eq_add hK hu j (N x) hx, Nat.add_comm]

end StableSequence
