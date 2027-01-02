import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.LadderProductFitsAnySeries`

A ladder product `∏_{k ≥ 1} (1 + c_k u^k)` with free coefficients `c_k` fits every series with
constant term `1`.

`ladder_product_fits`: over any commutative ring, for every sequence `f` with `f 0 = 1` and every
`N` there are `c_0, …, c_{N-1}` such that the polynomial `∏_{k < N} (1 + c_k X^{k+1})` has
coefficients `f 0, …, f N` in degrees `0, …, N`.

Consequence for `conj:tau-M-asymptotic-rep-theory` (triage of the conjecture backlog,
2027-01-01): writing a correction factor as a product `∏ (1 + c_k u^k)` with undetermined rung
coefficients is not a constraint on it. In that conjecture the product starts at `k = 2`, after
a cosine factor; the only content of the factorisation is then that the quotient by the cosine
has no term of degree one. The rung coefficients carry content only once a rule for them is
given (there: the recursion of `conj:q-beta-c-k-recursion-from-habiro-q-difference`).
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.LadderProductFitsAnySeries

open Polynomial

variable {R : Type*} [CommRing R]

/-- The ladder polynomial `∏_{k < N} (1 + c_k X^{k+1})`. -/
noncomputable def ladder (c : ℕ → R) (N : ℕ) : R[X] :=
  ∏ k ∈ Finset.range N, (1 + C (c k) * X ^ (k + 1))

theorem ladder_succ (c : ℕ → R) (N : ℕ) :
    ladder c (N + 1) = ladder c N * (1 + C (c N) * X ^ (N + 1)) := by
  unfold ladder; rw [Finset.prod_range_succ]

theorem ladder_congr {c c' : ℕ → R} {N : ℕ} (h : ∀ k < N, c k = c' k) :
    ladder c N = ladder c' N := by
  unfold ladder
  apply Finset.prod_congr rfl
  intro k hk
  rw [h k (Finset.mem_range.mp hk)]

/-- Coefficients of one more ladder factor. -/
theorem coeff_mul_factor (P : R[X]) (d : R) (m n : ℕ) :
    (P * (1 + C d * X ^ m)).coeff n = P.coeff n + if m ≤ n then d * P.coeff (n - m) else 0 := by
  rw [mul_add, mul_one, coeff_add, ← mul_assoc, coeff_mul_X_pow', mul_comm P (C d), coeff_C_mul]

/-- **A ladder product with free coefficients fits every series with constant term `1`.** -/
theorem ladder_product_fits (f : ℕ → R) (h0 : f 0 = 1) (N : ℕ) :
    ∃ c : ℕ → R, ∀ n ≤ N, (ladder c N).coeff n = f n := by
  induction N with
  | zero =>
    refine ⟨fun _ => 0, fun n hn => ?_⟩
    have : n = 0 := Nat.le_zero.mp hn
    subst this
    simp [ladder, h0]
  | succ N ih =>
    obtain ⟨c, hc⟩ := ih
    let d : R := f (N + 1) - (ladder c N).coeff (N + 1)
    refine ⟨Function.update c N d, fun n hn => ?_⟩
    have hP : ladder (Function.update c N d) N = ladder c N :=
      ladder_congr (fun k hk => Function.update_of_ne (Nat.ne_of_lt hk) _ _)
    rw [ladder_succ, hP, Function.update_self, coeff_mul_factor]
    rcases Nat.lt_or_ge n (N + 1) with hlt | hge
    · have hnot : ¬ (N + 1 ≤ n) := Nat.not_le.mpr hlt
      simp only [hnot, ↓reduceIte, add_zero]
      exact hc n (Nat.lt_succ_iff.mp hlt)
    · have hn' : n = N + 1 := le_antisymm hn hge
      subst hn'
      simp only [le_refl, ↓reduceIte, Nat.sub_self]
      rw [hc 0 (Nat.zero_le _), h0]
      simp only [d]
      ring

end QOU.BraidsAndKnots.LadderProductFitsAnySeries
