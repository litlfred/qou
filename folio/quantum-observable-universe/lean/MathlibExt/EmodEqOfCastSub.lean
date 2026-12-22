/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Data.Int.CharZero
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Residues that differ by a multiple of the modulus
-/

set_option autoImplicit false


namespace Complex.LineResidue

/-- Two residues modulo `N` that differ by a multiple of `N` are equal; the difference may be taken in any ring of
characteristic zero. -/
theorem emod_eq_of_cast_sub {R : Type*} [Ring R] [CharZero R] {N : ℤ} (hN : 0 < N) {a b k : ℤ}
    (h : ((b % N : ℤ) : R) - ((a % N : ℤ) : R) = k * N) : a % N = b % N := by
  have h2 : b % N - a % N = k * N := by exact_mod_cast h
  have a1 := Int.emod_nonneg a hN.ne'
  have a2 := Int.emod_lt_of_pos a hN
  have b1 := Int.emod_nonneg b hN.ne'
  have b2 := Int.emod_lt_of_pos b hN
  have c1 : k < 1 := by by_contra hh; push_neg at hh; nlinarith
  have c2 : -1 < k := by by_contra hh; push_neg at hh; nlinarith
  have hk : k = 0 := by omega
  rw [hk, zero_mul] at h2; linarith

end Complex.LineResidue
