import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The `q = 1` shadow gate of the `𝔔_β` ladder: the algebraic part

Algebraic lemmas behind `prop:q-beta-q-eq-one-shadow-gate`, over any commutative ring. The
limit statement itself (the archimedean step) is
`QOU.Transcendental.MassTheory.Backing.QBetaQEqOneShadowGate.shadow_gate`.

* The Jones polynomial of the positive Hopf link, `J_Hopf(q) = -q^{1/2} - q^{5/2}`, is a
  polynomial in `u = q^{1/2}`: `J(u) = -u - u⁵`, and `J_Hopf(1) = J(1) = -2`.
* (H2) forces `c₂ = -1`: if `1 + c₂ u² = 1 - u²` as polynomials in the ladder variable `u`,
  then comparing the `u²` coefficients gives `c₂ = -1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/q-beta-q-eq-one-shadow-gate.md
-/

namespace QOU.MassTheory.Backing.QBetaQEqOneShadowGate

open Polynomial

variable {R : Type*} [CommRing R]

/-- Jones polynomial of the positive Hopf link in `u = q^{1/2}`: `J = -u - u⁵`. -/
def jonesHopf (u : R) : R := -u - u ^ 5

/-- `J_Hopf(1) = -2` (at `q = 1`, `u = 1`). -/
theorem jonesHopf_one : jonesHopf (1 : R) = -2 := by
  simp only [jonesHopf, one_pow]; ring

/-- Step 1: (H2) forces `c₂(q) = -1` (compare the `u²` coefficients). -/
theorem c2_eq_neg_one {c : R} (h : (1 + C c * X ^ 2 : R[X]) = 1 - X ^ 2) : c = -1 := by
  have := congrArg (fun p : R[X] => p.coeff 2) h
  simp only [coeff_add, coeff_one, coeff_C_mul_X_pow, coeff_sub, coeff_X_pow] at this
  simpa using this

end QOU.MassTheory.Backing.QBetaQEqOneShadowGate
