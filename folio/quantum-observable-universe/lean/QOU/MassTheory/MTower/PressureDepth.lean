import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# Quantum pressure as the reciprocal depth mass of the renewal weights

Bean `qou-9f4h`; preregistration `docs/audits/2026-12-07-klambda-pressure-depth-prereg.md`.
Algebra over a commutative ring; no measured value, no `q₀`, no limit. Write `x = q⁻¹`
(`x * q = 1`) for the renewal weight ratio and `P = (q − 1)²/q` (`= [2] − 2`) for the quantum
pressure.

* `depth_partial`: `(1 − x)² · Σ_{j<n} j xʲ = x − n xⁿ + (n − 1) xⁿ⁺¹`, the finite depth mass.
* `tail_partial`: `(1 − x) · Σ_{j<n} x^{k+1+j} = x^{k+1} (1 − xⁿ)`, the weight beyond depth `k`.
* `pressure_scale`: `(1 − x)² q² = (q − 1)²`, so the infinite depth mass `x/(1 − x)²` is
  `q/(q − 1)² = 1/P`, and over the weight mass `x/(1 − x) = 1/(q − 1)` the mean depth is
  `q/(q − 1)`. The infinite sum is the one limit step, in
  `QOU/Transcendental/MassTheory/MTower/PressureDepth.lean`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.PressureDepth

open Finset

variable {R : Type*} [CommRing R]

/-- **Finite depth mass.** -/
theorem depth_partial (x : R) (n : ℕ) :
    (1 - x) ^ 2 * ∑ j ∈ range n, (j : R) * x ^ j
      = x - (n : R) * x ^ n + ((n : R) - 1) * x ^ (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    push_cast
    ring

/-- **Finite weight beyond depth `k`.** -/
theorem tail_partial (x : R) (k n : ℕ) :
    (1 - x) * ∑ j ∈ range n, x ^ (k + 1 + j) = x ^ (k + 1) * (1 - x ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    ring

/-- **The pressure scale.** With `x q = 1`, `(1 − x)² q² = (q − 1)²`. -/
theorem pressure_scale (x q : R) (h : x * q = 1) : (1 - x) ^ 2 * q ^ 2 = (q - 1) ^ 2 := by
  have : (1 - x) * q = q - 1 := by rw [sub_mul, one_mul, h]
  rw [← this]
  ring

end QOU.MassTheory.MTower.PressureDepth
