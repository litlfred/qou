import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Products of consecutive odd integers

Lower bounds for `1 · 3 ⋯ (2 r - 1)` and for `∏_{j ≤ M} |(2 j)² - (2 i + 1)²|`. The second bound does
not depend on `i < M`.
-/

set_option autoImplicit false

namespace MathlibExt.OddProducts

/-- The product `1 · 3 ⋯ (2 r - 1)`. -/
def oddProd (r : ℕ) : ℤ := ∏ m ∈ Finset.range r, (2 * (m : ℤ) + 1)

theorem oddProd_pos (r : ℕ) : 0 < oddProd r := Finset.prod_pos fun _ _ => by positivity

theorem oddProd_succ (r : ℕ) : oddProd (r + 1) = oddProd r * (2 * r + 1) :=
  Finset.prod_range_succ _ _

theorem oddProd_add_ge (r s : ℕ) : oddProd r * (2 * r : ℤ) ^ s ≤ oddProd (r + s) := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [← add_assoc, oddProd_succ, pow_succ, ← mul_assoc]
    refine mul_le_mul ih ?_ (by positivity) (oddProd_pos _).le
    push_cast; linarith [(Nat.cast_nonneg s : (0 : ℤ) ≤ s)]

theorem oddProd_add_le (r s : ℕ) : oddProd (r + s) ≤ oddProd r * (2 * ((r : ℤ) + s)) ^ s := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [← add_assoc, oddProd_succ, pow_succ, ← mul_assoc]
    have h0 := oddProd_pos r
    refine mul_le_mul (ih.trans ?_) ?_ (by positivity) (by positivity)
    · push_cast; gcongr; linarith
    · push_cast; linarith

/-- `2^r r! ≤ 2 r · 1 · 3 ⋯ (2 r - 1)`. -/
theorem two_pow_mul_factorial_le (n : ℕ) :
    (2 : ℤ) ^ (n + 1) * (n + 1).factorial ≤ 2 * (n + 1 : ℕ) * oddProd (n + 1) := by
  induction n with
  | zero => norm_num [oddProd]
  | succ n ih =>
    rw [Nat.factorial_succ, oddProd_succ (n + 1), pow_succ]
    have h0 := oddProd_pos (n + 1)
    push_cast at ih ⊢
    nlinarith [mul_le_mul_of_nonneg_left ih (by positivity : (0 : ℤ) ≤ 2 * (n + 1 + 1)),
      mul_pos h0 (by positivity : (0 : ℤ) < n + 1 + 1)]

/-- The product of `|(2 j)² - (2 i + 1)²|` over `1 ≤ j ≤ M` is at least `(1 · 3 ⋯ (2 M - 1))²`. -/
theorem oddProd_sq_le {i M : ℕ} (hi : i < M) :
    oddProd M ^ 2 ≤ ∏ j ∈ Finset.range M,
      (|2 * ((j : ℤ) + 1) - (2 * i + 1)| * (2 * ((j : ℤ) + 1) + (2 * i + 1))) := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hi.le
  have h1 : ∏ j ∈ Finset.range (i + r), |2 * ((j : ℤ) + 1) - (2 * i + 1)| =
      oddProd i * oddProd r := by
    rw [Finset.prod_range_add]
    congr 1
    · rw [oddProd, ← Finset.prod_range_reflect]
      refine Finset.prod_congr rfl fun j hj => ?_
      have hj := Finset.mem_range.1 hj
      have : ((i - 1 - j : ℕ) : ℤ) = i - 1 - j := by omega
      rw [this, show 2 * ((i : ℤ) - 1 - j + 1) - (2 * i + 1) = -(2 * j + 1) by ring, abs_neg,
        abs_of_pos (by positivity)]
    · refine Finset.prod_congr rfl fun j _ => ?_
      push_cast
      rw [show 2 * ((i : ℤ) + j + 1) - (2 * i + 1) = 2 * j + 1 by ring, abs_of_pos (by positivity)]
  have h2 : oddProd (i + 1) * ∏ j ∈ Finset.range (i + r), (2 * ((j : ℤ) + 1) + (2 * i + 1)) =
      oddProd (i + r + (i + 1)) := by
    rw [add_comm (i + r) (i + 1), oddProd, oddProd, Finset.prod_range_add _ (i + 1)]
    congr 1
    refine Finset.prod_congr rfl fun j _ => ?_
    push_cast; ring
  rw [Finset.prod_mul_distrib, h1]
  set P := ∏ j ∈ Finset.range (i + r), (2 * ((j : ℤ) + 1) + (2 * i + 1))
  have hP : oddProd i * P * (2 * i + 1) = oddProd (i + r + (i + 1)) := by
    rw [← h2, oddProd_succ]; ring
  have h3 := oddProd_add_ge (i + r) (i + 1)
  have h4 : oddProd (i + r) ≤ oddProd r * (2 * ((i + r : ℕ) : ℤ)) ^ i := by
    have := oddProd_add_le r i
    rw [add_comm r i] at this
    refine this.trans (le_of_eq ?_)
    push_cast; ring
  have hp1 := oddProd_pos r
  have hp2 := oddProd_pos (i + r)
  have hir : (0 : ℤ) < ((i + r : ℕ) : ℤ) := by exact_mod_cast (Nat.zero_le i).trans_lt hi
  have hP0 : 0 < P := Finset.prod_pos fun _ _ => by positivity
  have h5 : oddProd (i + r) ^ 2 * (2 * ((i + r : ℕ) : ℤ)) ≤
      oddProd i * oddProd r * P * (2 * i + 1) := by
    calc oddProd (i + r) ^ 2 * (2 * ((i + r : ℕ) : ℤ))
        = oddProd (i + r) * (oddProd (i + r) * (2 * ((i + r : ℕ) : ℤ))) := by ring
      _ ≤ (oddProd r * (2 * ((i + r : ℕ) : ℤ)) ^ i) *
            (oddProd (i + r) * (2 * ((i + r : ℕ) : ℤ))) := by gcongr
      _ = oddProd r * (oddProd (i + r) * (2 * ((i + r : ℕ) : ℤ)) ^ (i + 1)) := by ring
      _ ≤ oddProd r * oddProd (i + r + (i + 1)) := by gcongr
      _ = _ := by rw [← hP]; ring
  have h6 : (2 * i + 1 : ℤ) ≤ 2 * ((i + r : ℕ) : ℤ) := by omega
  refine le_of_mul_le_mul_right ?_ (by positivity : (0 : ℤ) < 2 * i + 1)
  exact (mul_le_mul_of_nonneg_left h6 (by positivity)).trans h5

end MathlibExt.OddProducts
