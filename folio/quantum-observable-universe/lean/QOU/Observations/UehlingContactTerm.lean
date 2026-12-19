import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.Ring

/-!
# The Uehling contact term: why the vacuum-polarisation coefficient is `1/15`

The leading vacuum-polarisation shift of an `S` level carries `V₄₀ = −4/15`. The `1/15` is the slope
at zero of the one-loop polarisation function, `Π′(0) = (α/3π) ∫_{4m²}^∞ (1 + 2m²/t) √(1 − 4m²/t) dt/t²`
(Uehling 1935, Serber 1935). In units `m = 1` the integral is `1/5`, so `Π′(0) = α/(15π)`.

This file proves the algebra that makes the integral elementary, over any commutative ring, with
the denominators cleared:
* `uehling_subst`: with `t = 4/(1 − u²)` (so `1/t = S/4`, `S = 1 − u²`, and `√(1 − 4/t) = u` on
  `0 ≤ u < 1`), the integrand times `dt/du = 8u w²`, where `w` is an inverse of `S`, is
  `(3u² − u⁴)/4`. Stated times `32`, with `S·w = 1` as the only hypothesis.
* `uehling_antiderivative`, `uehling_value`: `P₂₀(u) = 5u³ − u⁵` (that is `20·(u³ − u⁵/5)/4`) has
  formal derivative `5(3u² − u⁴)` and `P₂₀(1) − P₂₀(0) = 4`; dividing by `20` gives `1/5`.

The change of variables in the integral itself, and the square root on `[0,1)`, are analytic and are
not taken here. Checked numerically (45 digits) in the hydrogen-spectral-algebra findings of 2026-12-19.
No `sorry`, no axiom, no measured value.
-/

namespace QOU.Observations.UehlingContactTerm

open Polynomial

variable {R : Type*} [CommRing R]

/-- Under `1/t = S/4` with `S = 1 − u²` and `S·w = 1`, thirty-two times
`(1 + 2/t) · u / t² · 8u/S²` is `8(3u² − u⁴)`. -/
theorem uehling_subst (u w : R) (hw : (1 - u ^ 2) * w = 1) :
    (2 + (1 - u ^ 2)) * u * (1 - u ^ 2) ^ 2 * (8 * u * w ^ 2) = 8 * (3 * u ^ 2 - u ^ 4) := by
  have e : (2 + (1 - u ^ 2)) * u * (1 - u ^ 2) ^ 2 * (8 * u * w ^ 2)
      = 8 * ((3 - u ^ 2) * u ^ 2) * ((1 - u ^ 2) * w) ^ 2 := by ring
  rw [e, hw]; ring

/-- Twenty times the antiderivative `(X³ − X⁵/5)/4`: `P₂₀ = 5X³ − X⁵`. -/
noncomputable def uehlingP : R[X] := C 5 * X ^ 3 - X ^ 5

theorem uehling_antiderivative :
    derivative (uehlingP (R := R)) = 5 * (3 * X ^ 2 - X ^ 4) := by
  unfold uehlingP
  rw [derivative_sub, derivative_mul, derivative_C, derivative_X_pow, derivative_X_pow]
  simp only [zero_mul, zero_add, Nat.cast_ofNat, map_ofNat, show 3 - 1 = 2 from rfl,
    show 5 - 1 = 4 from rfl]
  ring

theorem uehling_value : (uehlingP (R := R)).eval 1 - (uehlingP (R := R)).eval 0 = 4 := by
  unfold uehlingP
  simp only [eval_mul, eval_C, eval_sub, eval_pow, eval_X]
  norm_num

end QOU.Observations.UehlingContactTerm
