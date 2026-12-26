/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Sequence
import Mathlib.Tactic.LinearCombination

/-!
# Characters on the torus

Over any commutative ring, `torusSum x y n = ∑_i x^i y^{n-i}` satisfies the three-term recurrence
of `x + y` when `x y = 1`, and the polynomials `chebyS n` with `S_n(x + y) = torusSum x y n` are
monic of degree `n`, hence linearly independent over a domain. These are the characters of the
spin corepresentations of `SU_q(2)` on its diagonal torus (`QOU.Transcendental.MathlibExt.Kesten.SUq2`).
-/

set_option autoImplicit false

namespace MathlibExt.SUq2

open Finset Polynomial

/-! ## Characters on the torus -/

section Torus

variable {R : Type*} [CommRing R]

/-- `∑_i x^i y^{n-i}`. -/
def torusSum (x y : R) (n : ℕ) : R := ∑ i ∈ range (n + 1), x ^ i * y ^ (n - i)

theorem torusSum_succ (x y : R) (n : ℕ) :
    torusSum x y (n + 1) = y * torusSum x y n + x ^ (n + 1) := by
  rw [torusSum, sum_range_succ, torusSum, mul_sum, Nat.sub_self, pow_zero, mul_one]
  congr 1
  refine sum_congr rfl fun i hi => ?_
  rw [Nat.sub_add_comm (Nat.lt_succ_iff.1 (mem_range.1 hi)), pow_succ]; ring

theorem torusSum_mul {x y : R} (h : x * y = 1) (n : ℕ) :
    (x + y) * torusSum x y (n + 1) = torusSum x y (n + 2) + torusSum x y n := by
  rw [torusSum_succ x y (n + 1), torusSum_succ x y n]
  linear_combination torusSum x y n * h

variable (R) in
/-- The polynomial `S_n` with `S_n(z + z⁻¹) = ∑_i z^{n-2i}`. -/
noncomputable def chebyS : ℕ → R[X]
  | 0 => 1
  | 1 => X
  | n + 2 => X * chebyS (n + 1) - chebyS n

theorem eval_chebyS {x y : R} (h : x * y = 1) (n : ℕ) :
    (chebyS R n).eval (x + y) = torusSum x y n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [chebyS, torusSum]
  | one => simp [chebyS, torusSum, sum_range_succ, add_comm]
  | more n h0 h1 =>
    rw [chebyS, eval_sub, eval_mul, eval_X, h0, h1, torusSum_mul h]; ring

theorem chebyS_monic [Nontrivial R] (n : ℕ) :
    (chebyS R n).Monic ∧ (chebyS R n).degree = n := by
  induction n using Nat.twoStepInduction with
  | zero => exact ⟨monic_one, degree_one⟩
  | one => exact ⟨monic_X, degree_X⟩
  | more n h0 h1 =>
    have hm : (X * chebyS R (n + 1)).Monic := monic_X.mul h1.1
    have hd : (X * chebyS R (n + 1)).degree = ((n + 2 : ℕ) : WithBot ℕ) := by
      rw [h1.1.degree_mul, degree_X, h1.2, ← Nat.cast_one, ← Nat.cast_add]
      congr 1; omega
    have hlt : (chebyS R n).degree < (X * chebyS R (n + 1)).degree := by
      rw [h0.2, hd]; exact_mod_cast (by omega : n < n + 2)
    exact ⟨hm.sub_of_left hlt, (degree_sub_eq_left_of_degree_lt hlt).trans hd⟩

theorem X_mul_chebyS (a : ℕ) :
    X * chebyS R a = chebyS R (a + 1) + if a = 0 then 0 else chebyS R (a - 1) := by
  cases a with
  | zero => simp [chebyS]
  | succ a => simp [chebyS]

theorem chebyS_linearIndependent (K : Type*) [CommRing K] [IsDomain K] :
    LinearIndependent K (chebyS K) :=
  Sequence.linearIndependent ⟨chebyS K, fun n => (chebyS_monic n).2⟩

end Torus

end MathlibExt.SUq2
