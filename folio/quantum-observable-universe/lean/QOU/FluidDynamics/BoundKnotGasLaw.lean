/-
  Bound-knot version of the quantum ideal gas law (conjecture class + proved identity).

  Free knots: Z(V) = V^N * W with W constant gives P V = N T  (corpus: quantum-ideal-gas-law).
  Bound knots: Z(V) = V^N * W(V), W the Gibbs bond factor (weights q^-cost), W' != 0.
  The pressure is defined by  P * Z = T * V * Z'  (so no division and no logarithm), and then
      P * Z = T * (N * Z + V^(N+1) * W')          (proved, generic CommRing)
  i.e. P V = N T + T * Delta with Delta = V W'/W the binding term.  No measured input.

  Open conjecture (class, no instance): a bound state at zero external pressure has
  Delta = -N, and the volume at which this holds is the bond length of
  `BondLengthFromPressure.BondLengthIsPressure`.
-/
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.Ring

set_option autoImplicit false

namespace QOU.FluidDynamics.BoundKnotGasLaw

open Polynomial

variable {R : Type*} [CommRing R]

/-- Partition function of N knots with bond factor `W`: `Z = X^N * W`. -/
noncomputable def partition (N : ℕ) (W : R[X]) : R[X] := X ^ N * W

/-- `X * (X^N)' = N * X^N`. -/
theorem X_mul_derivative_X_pow (N : ℕ) :
    (X : R[X]) * derivative (X ^ N) = C (N : R) * X ^ N := by
  cases N with
  | zero => simp
  | succ n =>
    rw [derivative_X_pow]
    simp only [Nat.add_sub_cancel]
    rw [pow_succ]
    simp
    ring

/-- The bound identity: `V Z' = N Z + X^N (V W')`. -/
theorem V_mul_derivative_partition (N : ℕ) (W : R[X]) :
    (X : R[X]) * derivative (partition N W) =
      C (N : R) * partition N W + X ^ N * (X * derivative W) := by
  unfold partition
  rw [derivative_mul]
  have h := X_mul_derivative_X_pow (R := R) N
  calc (X : R[X]) * (derivative (X ^ N) * W + X ^ N * derivative W)
      = (X * derivative (X ^ N)) * W + X ^ N * (X * derivative W) := by ring
    _ = C (N : R) * (X ^ N * W) + X ^ N * (X * derivative W) := by rw [h]; ring

/-- Free knots (`W` constant): the corpus law `V Z' = N Z`, i.e. `P V = N T`. -/
theorem free_gas (N : ℕ) (c : R) :
    (X : R[X]) * derivative (partition N (C c)) = C (N : R) * partition N (C c) := by
  rw [V_mul_derivative_partition]; simp

/-- Bound-knot gas data: pressure defined from `Z` by `P * Z = T * V * Z'`. -/
structure BoundGas (R : Type*) [CommRing R] where
  N : ℕ
  W : R[X]
  /-- temperature `T_q = ħ_q`. -/
  T : R

/-- Binding term numerator: `V W'`, so `Delta = V W' / W`. -/
noncomputable def bindTerm {R : Type*} [CommRing R] (g : BoundGas R) : R[X] := X * derivative g.W

/-- Bound law: `P Z = T (N Z + X^N (V W'))`. -/
theorem bound_law {R : Type*} [CommRing R] (g : BoundGas R) :
    C g.T * (X * derivative (partition g.N g.W)) =
      C g.T * (C (g.N : R) * partition g.N g.W + X ^ g.N * bindTerm g) := by
  rw [V_mul_derivative_partition]; rfl

/-- OPEN CONJECTURE (no instance). A bound state at zero external pressure has
    `V W' = -N W` at its equilibrium volume, and that volume is the bond length of
    `BondLengthIsPressure`. The class states the first half; the link to the bond length is
    the field `eq_volume`. -/
class BoundStateZeroPressure {R : Type*} [CommRing R] (g : BoundGas R) where
  eqVol : R
  zero_pressure : (X : R[X]).eval eqVol * (derivative g.W).eval eqVol
      = -(g.N : R) * g.W.eval eqVol

end QOU.FluidDynamics.BoundKnotGasLaw
