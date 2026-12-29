import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Prime.Defs

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Multiplicative functions from their values at the primes

A family `z` in a commutative monoid, one element for each prime, gives the function
`n ↦ ∏ z_p^{v_p(n)}` (`primeHom`). It is multiplicative in `n > 0` and in `z`.
-/

set_option autoImplicit false

namespace BostConnes

variable {M : Type*} [CommMonoid M]

/-- `n ↦ ∏ z_p^{v_p(n)}`, for a family `z` in a commutative monoid. -/
noncomputable def primeHom (z : Nat.Primes → M) (n : ℕ) : M :=
  n.factorization.prod fun p k => if h : p.Prime then z ⟨p, h⟩ ^ k else 1

theorem primeHom_mul (z : Nat.Primes → M) {n m : ℕ} (hn : 0 < n) (hm : 0 < m) :
    primeHom z (n * m) = primeHom z n * primeHom z m := by
  rw [primeHom, Nat.factorization_mul hn.ne' hm.ne', Finsupp.prod_add_index']
  · rfl
  · intro p; split_ifs <;> simp
  · intro p k l
    split_ifs
    · rw [pow_add]
    · rw [one_mul]

theorem primeHom_mul_left (w z : Nat.Primes → M) (n : ℕ) :
    primeHom (w * z) n = primeHom w n * primeHom z n := by
  rw [primeHom, primeHom, primeHom, ← Finsupp.prod_mul]
  refine Finsupp.prod_congr fun p _ => ?_
  split_ifs
  · rw [Pi.mul_apply, mul_pow]
  · rw [one_mul]

/-- The value for the family that is `c` at one prime and `1` elsewhere. -/
theorem primeHom_single (p : Nat.Primes) (c : M) (n : ℕ) :
    primeHom (fun q => if q = p then c else 1) n = c ^ n.factorization p := by
  rw [primeHom, Finsupp.prod, Finset.prod_eq_single (p : ℕ)]
  · rw [dif_pos p.2]
    exact congrArg (· ^ _) (if_pos rfl)
  · intro q _ hq
    by_cases h : q.Prime
    · rw [dif_pos h, if_neg (fun h' => hq (congrArg Subtype.val h')), one_pow]
    · rw [dif_neg h]
  · intro h
    rw [dif_pos p.2, Finsupp.notMem_support_iff.1 h, pow_zero]

end BostConnes
