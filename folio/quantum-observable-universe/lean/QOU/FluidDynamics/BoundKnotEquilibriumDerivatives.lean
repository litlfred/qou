import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# One equilibrium equation, then its derivatives (bound-knot gas, conjecture-conditional)

Issue #13793. Builds on `BoundKnotGasLaw` (`Z = X^(n+1) * W`, pressure from `P * Z = T * V * Z'`).
Generic commutative ring, no division, no measured input.

Write `B = (n+1) W + X W'` (the numerator of `N + Δ`, `N = n + 1`). Then:

* **Proved** (`deriv_partition`): `Z' = X^n * B`. Zero pressure at `v` is `B(v) = 0`.
* **Proved** (`second_deriv_at_root`): at a root of `B`, `Z''(v) = v^n * B'(v)`. So the
  *stiffness* of the bound state is `B'(v)`, read off the same `W` that fixed `v`.
* **Proved** (`third_deriv_at_root`): at a root, `v * Z'''(v) = 2 n * Z''(v) + v^(n+1) * B''(v)`.
  So the first anharmonic correction is `B''(v)`, again from `W` alone.

What is NOT shown: that this `W` is the Gibbs bond factor of a diatomic, nor that `v` is the bond
length (open class `BoundKnotGasLaw.BoundStateZeroPressure`). The file only shows that, *if* a bond
factor `W` is given, equilibrium, stiffness and the leading anharmonic term all come from `W`.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.BoundKnotEquilibriumDerivatives

open Polynomial

variable {R : Type*} [CommRing R]

/-- `Z = X^n * W` partition function. -/
noncomputable def Z (n : ℕ) (W : R[X]) : R[X] := X ^ n * W

/-- `B = (n+1) W + X W'`. -/
noncomputable def B (n : ℕ) (W : R[X]) : R[X] := C ((n + 1 : ℕ) : R) * W + X * derivative W

theorem deriv_partition (n : ℕ) (W : R[X]) :
    derivative (Z (n + 1) W) = X ^ n * B n W := by
  unfold Z B
  rw [derivative_mul, derivative_X_pow]
  simp only [Nat.add_sub_cancel]
  rw [pow_succ]
  simp only [map_natCast]
  ring

theorem v_mul_eval_deriv_X_pow (n : ℕ) (v : R) :
    v * eval v (derivative ((X : R[X]) ^ n)) = (n : R) * v ^ n := by
  cases n with
  | zero => simp
  | succ m =>
    rw [derivative_X_pow, Nat.add_sub_cancel]
    simp [pow_succ]
    ring

/-- At a root `v` of `B`, `Z''(v) = v^n B'(v)`. -/
theorem second_deriv_at_root (n : ℕ) (W : R[X]) (v : R) (hB : eval v (B n W) = 0) :
    eval v (derivative (derivative (Z (n + 1) W))) = v ^ n * eval v (derivative (B n W)) := by
  rw [deriv_partition, derivative_mul]
  simp [hB]

/-- At a root `v` of `B`: `v Z'''(v) = 2 n Z''(v) + v^(n+1) B''(v)`. -/
theorem third_deriv_at_root (n : ℕ) (W : R[X]) (v : R) (hB : eval v (B n W) = 0) :
    v * eval v (derivative (derivative (derivative (Z (n + 1) W)))) =
      2 * (n : R) * eval v (derivative (derivative (Z (n + 1) W)))
        + v ^ (n + 1) * eval v (derivative (derivative (B n W))) := by
  rw [second_deriv_at_root n W v hB, deriv_partition]
  have h := v_mul_eval_deriv_X_pow n v
  simp only [derivative_mul, derivative_add, eval_add, eval_mul, eval_pow, eval_X, hB, mul_zero, zero_add]
  linear_combination (2 * eval v (derivative (B n W))) * h

end QOU.FluidDynamics.BoundKnotEquilibriumDerivatives
