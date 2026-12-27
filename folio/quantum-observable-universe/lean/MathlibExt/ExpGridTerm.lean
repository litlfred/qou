import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Ring.Commute
import Mathlib.Data.Nat.Cast.Basic
import Mathlib.Tactic.Ring

/-!
# The terms `(a + b β) ^ k α ^ (a l) γ ^ (b l)`
-/

set_option autoImplicit false

namespace MathlibExt.ExpGridTerm

variable {R : Type*} [CommRing R] {q : ℕ}

/-- The value of the `k`-th derivative of `α ^ (a z) γ ^ (b z)` at `l`, for `i = (a, b)` and `γ = α ^ β`, without the power of the logarithm. -/
def term (α β γ : R) (k l : ℕ) (i : Fin q × Fin q) : R := (((i.1 : ℕ) : R) + ((i.2 : ℕ) : R) * β) ^ k * α ^ (i.1 * l : ℕ) * γ ^ (i.2 * l : ℕ)

theorem map_term {S : Type*} [CommRing S] (φ : R →+* S) (α β γ : R) (k l : ℕ) (i : Fin q × Fin q) :
    φ (term α β γ k l i) = term (φ α) (φ β) (φ γ) k l i := by
  simp [term]

/-- Common denominators: a power of `D` times a term is a product of multiples of `D α`, `D β`, `D γ`. -/
theorem mul_term (D α β γ : R) (k l N : ℕ) (hN : q * l ≤ N) (i : Fin q × Fin q) :
    D ^ (k + 2 * N) * term α β γ k l i = (((i.1 : ℕ) : R) * D + ((i.2 : ℕ) : R) * (D * β)) ^ k * (D * α) ^ (i.1 * l : ℕ) * (D * γ) ^ (i.2 * l : ℕ) *
      D ^ (2 * N - i.1 * l - i.2 * l) := by
  have h1 : (i.1 : ℕ) * l ≤ N := (Nat.mul_le_mul_right l i.1.2.le).trans hN
  have h2 : (i.2 : ℕ) * l ≤ N := (Nat.mul_le_mul_right l i.2.2.le).trans hN
  have h3 : k + 2 * N = k + i.1 * l + i.2 * l + (2 * N - i.1 * l - i.2 * l) := by omega
  have h4 : ((i.1 : ℕ) : R) * D + ((i.2 : ℕ) : R) * (D * β) = D * (((i.1 : ℕ) : R) + ((i.2 : ℕ) : R) * β) := by ring
  rw [h4]
  conv_lhs => rw [h3]
  rw [term, mul_pow, mul_pow, mul_pow, pow_add, pow_add, pow_add]
  ring

end MathlibExt.ExpGridTerm
