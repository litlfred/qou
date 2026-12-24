import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Int.GCD
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Prime.Int
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# The divided-power core of the Hilbert–Niven transcendence proofs

Every Hilbert–Niven style proof that `e` or `π` is transcendental works with the
auxiliary polynomial `P = X^{p−1}·f(X)^p` (`f ∈ ℤ[X]`, `p` prime) and the number

  `S(P) = Σ_j P^{(j)}(0) = Σ_j j!·[Xʲ]P`,

which is what the integral `∫₀^∞ P(x) e^{−x} dx` evaluates to, because
`∫₀^∞ xʲ e^{−x} dx = j!`. In divided-power terms: `P = Σ_j (j!·[Xʲ]P)·γ_j(X)` with
`γ_j(X) = Xʲ/j!`, and `S(P)` is the sum of the divided-power coordinates.

The proof then has one arithmetic half and one size half. This file proves the
arithmetic half, with no `ℝ`, no integral and no limit:

* `niven_core`: `S(P) ≡ (p−1)!·f(0)^p (mod p!)`.
* `factorial_pred_dvd_niven_sum`: `(p−1)! ∣ S(P)`.
* `not_factorial_dvd_niven_sum`: if `p ∤ f(0)` then `p! ∤ S(P)`, so `S(P)/(p−1)!` is an
  integer not divisible by `p`, and in particular nonzero.

The size half (`|∫ …| ≤ C^p`, contradicting the above for large `p`) is an estimate at
the real place and is not in this file. For `π` the argument also needs the symmetric
functions of the conjugates of `iπ`, which is not formalised here either. So this file
does **not** prove that `π` is transcendental; it isolates the part of the classical
proof that is pure divided-power arithmetic.

-- Ref: [niven1947] I. Niven, A simple proof that π is irrational, Bull. AMS 53 (1947).
-- Ref: [lindemann1882] F. Lindemann, Über die Zahl π, Math. Ann. 20 (1882).
-/

namespace QOU.Core.NivenDividedPowerCore

open Polynomial Finset

/-- The Niven sum `S(P) = Σ_{j < M} j!·[Xʲ]P`, the sum of the divided-power coordinates
of `P` (equal to `Σ_j P^{(j)}(0)` once `M > deg P`). -/
def nivenSum (P : ℤ[X]) (M : ℕ) : ℤ := ∑ j ∈ range M, (j.factorial : ℤ) * P.coeff j

/-- The auxiliary polynomial `X^{p−1}·f^p`. -/
noncomputable def nivenPoly (f : ℤ[X]) (p : ℕ) : ℤ[X] := X ^ (p - 1) * f ^ p

theorem nivenPoly_coeff (f : ℤ[X]) (p j : ℕ) :
    (nivenPoly f p).coeff j = if p - 1 ≤ j then (f ^ p).coeff (j - (p - 1)) else 0 := by
  unfold nivenPoly
  rw [coeff_X_pow_mul']

theorem nivenPoly_coeff_pred (f : ℤ[X]) (p : ℕ) :
    (nivenPoly f p).coeff (p - 1) = f.coeff 0 ^ p := by
  rw [nivenPoly_coeff, if_pos le_rfl, Nat.sub_self, coeff_zero_eq_eval_zero, eval_pow,
    ← coeff_zero_eq_eval_zero]

/-- **The divided-power core.** `S(P) ≡ (p−1)!·f(0)^p (mod p!)` for `P = X^{p−1} f^p`. -/
theorem niven_core (f : ℤ[X]) {p M : ℕ} (hp : 1 ≤ p) (hM : p - 1 < M) :
    (p.factorial : ℤ) ∣
      nivenSum (nivenPoly f p) M - ((p - 1).factorial : ℤ) * f.coeff 0 ^ p := by
  unfold nivenSum
  rw [← Finset.add_sum_erase _ _ (mem_range.2 hM), nivenPoly_coeff_pred, add_sub_cancel_left]
  apply Finset.dvd_sum
  intro j hj
  have hjne : j ≠ p - 1 := (Finset.mem_erase.1 hj).1
  rcases lt_or_gt_of_ne hjne with hlt | hgt
  · rw [nivenPoly_coeff, if_neg (by omega), mul_zero]
    exact dvd_zero _
  · apply Dvd.dvd.mul_right
    exact_mod_cast Nat.factorial_dvd_factorial (by omega)

/-- `(p−1)!` divides the Niven sum. -/
theorem factorial_pred_dvd_niven_sum (f : ℤ[X]) {p M : ℕ} (hp : 1 ≤ p) (hM : p - 1 < M) :
    ((p - 1).factorial : ℤ) ∣ nivenSum (nivenPoly f p) M := by
  have h1 := niven_core f hp hM
  have h2 : ((p - 1).factorial : ℤ) ∣ (p.factorial : ℤ) := by
    exact_mod_cast Nat.factorial_dvd_factorial (Nat.sub_le p 1)
  have h3 := h2.trans h1
  have h4 : ((p - 1).factorial : ℤ) ∣ ((p - 1).factorial : ℤ) * f.coeff 0 ^ p :=
    dvd_mul_right _ _
  have := dvd_add h3 h4
  simpa using this

/-- **Not divisible by `p!`.** If `p` is prime and `p ∤ f(0)`, then `p! ∤ S(P)`. -/
theorem not_factorial_dvd_niven_sum (f : ℤ[X]) {p M : ℕ} (hp : p.Prime) (hM : p - 1 < M)
    (hf : ¬ (p : ℤ) ∣ f.coeff 0) :
    ¬ (p.factorial : ℤ) ∣ nivenSum (nivenPoly f p) M := by
  intro hS
  have h1 := niven_core f hp.one_lt.le hM
  have h2 : (p.factorial : ℤ) ∣ ((p - 1).factorial : ℤ) * f.coeff 0 ^ p := by
    have := dvd_sub hS h1
    simpa using this
  have hfact : (p.factorial : ℤ) = (p : ℤ) * ((p - 1).factorial : ℤ) := by
    have : p.factorial = p * (p - 1).factorial := by
      conv_lhs => rw [show p = (p - 1) + 1 by have := hp.one_lt; omega]
      rw [Nat.factorial_succ]
      congr 1
      have := hp.one_lt; omega
    exact_mod_cast this
  rw [hfact, mul_comm (p : ℤ)] at h2
  have hpos : ((p - 1).factorial : ℤ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos _).ne'
  have h3 : (p : ℤ) ∣ f.coeff 0 ^ p := (mul_dvd_mul_iff_left hpos).1 h2
  have hpZ : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
  exact hf (hpZ.dvd_of_dvd_pow h3)

end QOU.Core.NivenDividedPowerCore
