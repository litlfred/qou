import MathlibExt.QStepBasic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring

/-!
# Backing for `prop:alpha-basis-knot-delta-q`

For the two-strand torus knot `T_{2,k}` the top-channel decoration is
`δ^top_q(T_{2,k}) = q^w − q^{−w}` with writhe `w = (m − 1)·p = k` (braid `σ₁^k ∈ B₂`),
and `δ^top_q(T_{2,k}) = h·[k]_q` with `h = q − q⁻¹` and the quantum integer given as
the **sum** `[k]_q = Σ_{j<k} q^{k−1−2j}` (`QStep.qIntSym`) — not as a quotient, so the identity is the
telescoping fact of the narrative proof and not a definitional unfolding.

Ground ring: any `CommRing R` with `q` a unit (`ℤ[q^{±1}]` is the intended instance).
No division and no field appear. Parity of `k` plays no role.
-/

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/alpha-basis-knot-delta-q.md

namespace QOU.MassTheory.Backing.AlphaBasisKnotDeltaQ

variable {R : Type*} [CommRing R]

/-- Writhe of the torus braid `(σ₁ ⋯ σ_{m−1})^p ∈ B_m`: `(m − 1)·p` positive crossings. -/
def writhe (m p : ℕ) : ℕ := (m - 1) * p

/-- Top-channel decoration `δ^top_q(T_{m,p}) = q^w − q^{−w}`, `w = (m − 1)p`. -/
def deltaTop (q : Rˣ) (m p : ℕ) : R :=
  (q : R) ^ writhe m p - ((q⁻¹ : Rˣ) : R) ^ writhe m p

/-- **Telescoping identity** `h·[k]_q = q^k − q^{−k}` with `h = q − q⁻¹`, for every `k`. -/
theorem h_mul_qInt (q : Rˣ) (k : ℕ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * QStep.qIntSym (q : R) (↑q⁻¹ : R) k = (q : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ k :=
  (mul_comm _ _).trans (QStep.qIntSym_mul_stepTwo _ _ k)

/-- **`prop:alpha-basis-knot-delta-q`.** For the two-strand torus knot `T_{2,k}`:
`δ^top_q(T_{2,k}) = q^k − q^{−k} = h·[k]_q`, with `h = q − q⁻¹` and `[k]_q` the
monomial sum; if moreover `h` is a unit, `[k]_q` equals the quotient form
`(q^k − q^{−k})·h⁻¹`. -/
theorem alpha_basis_knot_delta_q (q : Rˣ) (k : ℕ) :
    deltaTop q 2 k = (q : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ k ∧
    deltaTop q 2 k = ((q : R) - ((q⁻¹ : Rˣ) : R)) * QStep.qIntSym (q : R) (↑q⁻¹ : R) k ∧
    ∀ h : Rˣ, (h : R) = (q : R) - ((q⁻¹ : Rˣ) : R) →
      QStep.qIntSym (q : R) (↑q⁻¹ : R) k = ((q : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ k) * ((h⁻¹ : Rˣ) : R) := by
  have hw : deltaTop q 2 k = (q : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ k := by
    simp [deltaTop, writhe]
  refine ⟨hw, hw.trans (h_mul_qInt q k).symm, fun h hh => ?_⟩
  rw [← h_mul_qInt q k, ← hh, mul_comm (h : R), mul_assoc, Units.mul_inv, mul_one]

end QOU.MassTheory.Backing.AlphaBasisKnotDeltaQ
