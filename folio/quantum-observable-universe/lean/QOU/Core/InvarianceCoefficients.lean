import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.InvarianceCoefficients — coefficients of exp and log fixed by invariance

Owner, 2026-12-05: a formal group law fixes the growth rate of its own logarithm and exponential
(`n!` for `exp` and `sin`/`cos`, `n` for `ln`), while `Γ` carries no group law of its own. This file
is the division-free algebra of that statement, over any commutative ring.

* `qfact_mul_eq_one`: if `a 0 = 1` and `[n+1]_q · a (n+1) = a n` (the Jackson-derivative form of
  `D_q f = f`, translation invariance for the quantum exponential), then `[n]_q! · a n = 1`. At
  `q = 1` (`qint_one`) this is `n! · a n = 1`, the exponential of `Ĝₐ`.
* `log_coeff`: if `b 1 = 1` and `(n+1) b (n+1) + n b n = 0` for `n ≥ 1` (the coefficient form of
  `(1 + x) L′ = 1`, the invariant differential `dx/(1+x)` of `Ĝₘ`), then `n · b n = (-1)^(n+1)`.

The `q`-number replaces `n`: `[n]_q! = Γ_q(n+1)` at integers, the generalisation toward `SU_q(2)`
(owner: not all one-dimensional). Nothing here claims `SU_q(2)` matrix coefficients.

No empirical value enters this file.
-/

namespace QOU.Core.InvarianceCoefficients

open Finset

variable {R : Type*} [CommRing R]

/-- The `q`-integer `[n]_q = 1 + q + ⋯ + q^(n-1)`. -/
def qint (q : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ i

/-- The `q`-factorial `[n]_q!`. -/
def qfact (q : R) (n : ℕ) : R := ∏ i ∈ range n, qint q (i + 1)

theorem qint_one (n : ℕ) : qint (1 : R) n = n := by
  simp [qint]

theorem qfact_one (n : ℕ) : qfact (1 : R) n = (n.factorial : R) := by
  induction n with
  | zero => simp [qfact]
  | succ n ih =>
    rw [qfact, prod_range_succ, ← qfact, ih, qint_one, Nat.factorial_succ]
    push_cast; ring

theorem qfact_succ (q : R) (n : ℕ) : qfact q (n + 1) = qfact q n * qint q (n + 1) := by
  simp [qfact, prod_range_succ]

/-- Translation invariance `D_q f = f` with `f 0 = 1` forces `[n]_q! · aₙ = 1`. -/
theorem qfact_mul_eq_one (q : R) (a : ℕ → R) (h0 : a 0 = 1)
    (h : ∀ n, qint q (n + 1) * a (n + 1) = a n) (n : ℕ) : qfact q n * a n = 1 := by
  induction n with
  | zero => simp [qfact, h0]
  | succ n ih =>
    rw [qfact_succ]
    calc qfact q n * qint q (n + 1) * a (n + 1)
        = qfact q n * (qint q (n + 1) * a (n + 1)) := by ring
      _ = 1 := by rw [h n]; exact ih

/-- At `q = 1`: `n! · aₙ = 1`, the exponential series of `Ĝₐ`. -/
theorem factorial_mul_eq_one (a : ℕ → R) (h0 : a 0 = 1)
    (h : ∀ n : ℕ, ((n : R) + 1) * a (n + 1) = a n) (n : ℕ) : (n.factorial : R) * a n = 1 := by
  have h' : ∀ n, qint (1 : R) (n + 1) * a (n + 1) = a n := by
    intro n; rw [qint_one]; push_cast; exact h n
  have := qfact_mul_eq_one (1 : R) a h0 h' n
  rwa [qfact_one] at this

/-- Invariant differential of `Ĝₘ`: `(1 + x) L′ = 1`, in coefficients, forces `n · bₙ = (-1)^(n+1)`. -/
theorem log_coeff (b : ℕ → R) (h1 : b 1 = 1)
    (h : ∀ n : ℕ, 1 ≤ n → ((n : R) + 1) * b (n + 1) + n * b n = 0) (n : ℕ) (hn : 1 ≤ n) :
    (n : R) * b n = (-1) ^ (n + 1) := by
  induction n, hn using Nat.le_induction with
  | base => simp [h1]
  | succ n hn ih =>
    have := h n hn
    push_cast
    calc ((n : R) + 1) * b (n + 1) = -((n : R) * b n) := by linear_combination this
      _ = (-1) ^ (n + 1 + 1) := by rw [ih]; ring

end QOU.Core.InvarianceCoefficients
