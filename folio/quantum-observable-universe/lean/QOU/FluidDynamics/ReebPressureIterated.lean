import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.Defs

/-!
# Iterated Reeb second difference and the doubling law of the pressure

Issue #13793. Generic commutative ring `R`, `q * qi = 1`, no division, no measured value.

* `secondDiff_pow`: the second difference of `x ↦ c * q^x` is `(q-1)^2` times it.
* `secondDiff_iter`: `k` iterations multiply by `((q-1)^2)^k`.
* `pressure_sq`: with `P = q + qi - 2`, the pressure at `q²` is `P * (P + 4)`.

Scope (a). That an unfolding of a q-tetrahedron is this iteration is NOT claimed.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ReebPressureIterated

variable {R : Type*} [CommRing R]

/-- Pressure `q + qi - 2`. -/
def P (q qi : R) : R := q + qi - 2

/-- Second difference on sequences indexed by ℕ. -/
def secondDiff (f : ℕ → R) : ℕ → R := fun x => f (x + 2) + f x - 2 * f (x + 1)

theorem secondDiff_pow (q c : R) :
    secondDiff (fun n => c * q ^ n) = fun x => (q - 1) ^ 2 * (c * q ^ x) := by
  funext x; unfold secondDiff; ring

theorem secondDiff_iter (q c : R) (k : ℕ) :
    (secondDiff^[k]) (fun n => c * q ^ n) = fun x => ((q - 1) ^ 2) ^ k * (c * q ^ x) := by
  induction k with
  | zero => funext x; simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih]
    funext x; unfold secondDiff; ring

/-- Pressure at `q²` is `P (P + 4)`. -/
theorem pressure_sq (q qi : R) (h : q * qi = 1) :
    P (q * q) (qi * qi) = P q qi * (P q qi + 4) := by
  unfold P
  have : (q * q) * (qi * qi) = 1 := by rw [mul_mul_mul_comm, h, one_mul]
  linear_combination (-2 : R) * h

end QOU.FluidDynamics.ReebPressureIterated
