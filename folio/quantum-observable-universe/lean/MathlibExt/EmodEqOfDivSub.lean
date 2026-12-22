/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Data.Int.CharZero
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Residues whose quotients differ by an integer
-/

set_option autoImplicit false


namespace Complex.LineResidue

/-- Two residues modulo `N` whose quotients by `N` differ by an integer are equal. -/
theorem emod_eq_of_neg_div_sub {K : Type*} [Field K] [CharZero K] {N : ℤ} (hN : 0 < N) {a b k : ℤ}
    (h : -((a % N : ℤ) : K) / N - -((b % N : ℤ) : K) / N = k) : a % N = b % N := by
  have hN' : (N : K) ≠ 0 := Int.cast_ne_zero.2 hN.ne'
  have h1 : ((b % N : ℤ) : K) - ((a % N : ℤ) : K) = k * N := by
    field_simp at h; linear_combination h
  have h2 : b % N - a % N = k * N := by exact_mod_cast h1
  have a1 := Int.emod_nonneg a hN.ne'
  have a2 := Int.emod_lt_of_pos a hN
  have b1 := Int.emod_nonneg b hN.ne'
  have b2 := Int.emod_lt_of_pos b hN
  have c1 : k < 1 := by by_contra hh; push_neg at hh; nlinarith
  have c2 : -1 < k := by by_contra hh; push_neg at hh; nlinarith
  have hk : k = 0 := by omega
  rw [hk, zero_mul] at h2; linarith

end Complex.LineResidue
