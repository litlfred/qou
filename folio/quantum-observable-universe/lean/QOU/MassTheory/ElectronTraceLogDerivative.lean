import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# The energy reading of the electron trace is its writhe, as a ring identity

The convention-D electron trace is `τ_e = N/D` with `N = q³(q⁴ + 1)` and `D = (q² + 1)²`
(`E0WeightCandidates.tau_electron`). The energy reading `q ∂_q log τ_e = q(N'/N − D'/D)` at
`q = 1` is `3`, the writhe of `σ₀σ₁σ₀`. Cleared of denominators, this is the polynomial
identity `N'(1)·D(1) − N(1)·D'(1) = 3·N(1)·D(1)` in the formal derivative, which holds over
every commutative ring (`electron_log_derivative_at_one`): `N(1) = 2`, `D(1) = 4`,
`N'(1) = 10`, `D'(1) = 8`, and `10·4 − 2·8 = 24 = 3·2·4`.

The analytic reading (`HasDerivAt`, `τ_e(1) = 1/2`, `τ_e'(1) = 3/2`) is in
`QOU.Transcendental.MuonCarrierHeckeObstruction`.
-/

namespace QOU.MassTheory.ElectronTraceLogDerivative

open Polynomial

variable {R : Type*} [CommRing R]

/-- The numerator `q³(q⁴ + 1)` of the electron trace. -/
noncomputable def tauNum : R[X] := X ^ 3 * (X ^ 4 + 1)

/-- The denominator `(q² + 1)²` of the electron trace. -/
noncomputable def tauDen : R[X] := (X ^ 2 + 1) ^ 2

theorem tauNum_eval_one : (tauNum : R[X]).eval 1 = 2 := by
  simp [tauNum]; norm_num

theorem tauDen_eval_one : (tauDen : R[X]).eval 1 = 4 := by
  simp [tauDen]; norm_num

theorem tauNum_derivative_eval_one : (derivative (tauNum : R[X])).eval 1 = 10 := by
  simp [tauNum, derivative_mul]; norm_num

theorem tauDen_derivative_eval_one : (derivative (tauDen : R[X])).eval 1 = 8 := by
  simp [tauDen, derivative_pow]; norm_num

/-- **The energy reading at `q = 1` is the writhe `3`**, with denominators cleared:
`N'(1) D(1) − N(1) D'(1) = 3 · N(1) D(1)`. -/
theorem electron_log_derivative_at_one :
    (derivative (tauNum : R[X])).eval 1 * (tauDen : R[X]).eval 1 -
        (tauNum : R[X]).eval 1 * (derivative (tauDen : R[X])).eval 1 =
      3 * ((tauNum : R[X]).eval 1 * (tauDen : R[X]).eval 1) := by
  rw [tauNum_eval_one, tauDen_eval_one, tauNum_derivative_eval_one, tauDen_derivative_eval_one]
  norm_num

end QOU.MassTheory.ElectronTraceLogDerivative
