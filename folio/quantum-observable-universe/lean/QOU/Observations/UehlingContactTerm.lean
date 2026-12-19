import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The Uehling contact term: why the vacuum-polarisation coefficient is `1/15`

The leading vacuum-polarisation shift of an `S` level carries `V₄₀ = −4/15`. The `1/15` is the slope
at zero of the one-loop polarisation function, `Π′(0) = (α/3π) ∫_{4m²}^∞ (1 + 2m²/t) √(1 − 4m²/t) dt/t²`
(Uehling 1935, Serber 1935). In units `m = 1` the integral is `1/5`, so `Π′(0) = α/(15π)`.

This file proves the algebra that makes the integral elementary, over any field:
* `uehling_subst`: with `t = 4/(1 − u²)` (so `√(1 − 4/t) = u` on `0 ≤ u < 1`), the integrand times
  `dt/du = 8u/(1 − u²)²` is the polynomial `(3u² − u⁴)/4`.
* `uehling_antiderivative`: `P(u) = (u³ − u⁵/5)/4` has formal derivative `(3u² − u⁴)/4`, and
  `P(1) − P(0) = 1/5`.

The change of variables in the integral itself, and the square root on `[0,1)`, are analytic and are
not taken here. Checked numerically (45 digits) in the hydrogen-spectral-algebra findings of 2026-12-19.
No `sorry`, no axiom, no measured value.
-/

namespace QOU.Observations.UehlingContactTerm

open Polynomial

variable {K : Type*} [Field K]

/-- Under `t = 4/(1 − u²)`, `(1 + 2/t) · u / t² · 8u/(1 − u²)² = (3u² − u⁴)/4`. -/
theorem uehling_subst (u : K) (hu : 1 - u ^ 2 ≠ 0) (h2 : (2 : K) ≠ 0) :
    (1 + 2 / (4 / (1 - u ^ 2))) * u / (4 / (1 - u ^ 2)) ^ 2 * (8 * u / (1 - u ^ 2) ^ 2) =
      (3 * u ^ 2 - u ^ 4) / 4 := by
  have h4 : (4 : K) ≠ 0 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact mul_ne_zero h2 h2
  field_simp
  ring

/-- The antiderivative `P = (X³ − X⁵/5)/4`. -/
noncomputable def uehlingP : K[X] := C (1 / 4 : K) * (X ^ 3 - C (1 / 5 : K) * X ^ 5)

theorem uehling_antiderivative (h5 : (5 : K) ≠ 0) :
    derivative (uehlingP (K := K)) = C (1 / 4 : K) * (C 3 * X ^ 2 - X ^ 4) := by
  unfold uehlingP
  simp only [derivative_mul, derivative_C, derivative_sub, derivative_X_pow, zero_mul, zero_add]
  have : C (1 / 5 : K) * C ((5 : ℕ) : K) = 1 := by
    rw [← C_mul]; push_cast; rw [one_div, inv_mul_cancel₀ h5, C_1]
  calc C (1 / 4 : K) * (C ((3 : ℕ) : K) * X ^ (3 - 1) - C (1 / 5 : K) * (C ((5 : ℕ) : K) * X ^ (5 - 1)))
      = C (1 / 4 : K) * (C ((3 : ℕ) : K) * X ^ 2 - (C (1 / 5 : K) * C ((5 : ℕ) : K)) * X ^ 4) := by ring_nf
    _ = C (1 / 4 : K) * (C 3 * X ^ 2 - X ^ 4) := by rw [this]; push_cast; simp

theorem uehling_value (h2 : (2 : K) ≠ 0) (h5 : (5 : K) ≠ 0) :
    (uehlingP (K := K)).eval 1 - (uehlingP (K := K)).eval 0 = 1 / 5 := by
  unfold uehlingP
  have h4 : (4 : K) ≠ 0 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact mul_ne_zero h2 h2
  simp only [eval_mul, eval_C, eval_sub, eval_pow, eval_X]
  field_simp
  ring

end QOU.Observations.UehlingContactTerm
