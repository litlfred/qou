import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Ring.Defs

/-!
# Reeb pressure of a braid generator, and the Hecke absorption coefficient

Issue #13793. Generic ring `R` (not necessarily commutative), no division, no measured value.

The Reeb dilation step of `QOU.Core.ReebWeightGrading` acts on weight `n` by `u ^ n`. Its
**pressure operator** is `reebOp u ui = u + ui - 2` (second difference of `u ^ x` over `u ^ (x+1)`,
`BondLengthFromPressure.reebPressure_eq`), for a unit `u` with inverse `ui`.

Take for `u` a braid generator `σ` (a unit with inverse `σi`). Then:

* **Proved** (`reebOp_sq`): the pressure at the monodromy `σ²` is `(σ - σi)²`. This is a ring
  identity, no relation needed.
* **Proved** (`reebOp_sq_hecke`): under the Hecke relation `σ² = h σ + 1`, `σ - σi = h` and so the
  pressure at the monodromy is the scalar-square `h²`, the square of the absorption coefficient
  of the reduction `σ² → hσ + 1`.
* **Proved** (`reebOp_sq_scalar`): for the scalar `σ = q`, `h = q - qi` and the monodromy
  pressure `q² + qi² - 2 = h²` is the Reeb pressure `q + qi - 2` taken at `q²`.
* **Proved** (`trace_sq_hecke`): `σ² + σi² = 2 + h²`, the `tr σ² = 2 + h²` of the pion/EM note.

Nothing here says a bond length or force constant is this pressure; that is the open class
`BondLengthFromPressure.BondLengthIsPressure`. Scope: a ring-level statement of the *form*
coincidence, now an identity. No instance, no sorry.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ReebPressureBraided

variable {R : Type*} [Ring R]

/-- The Reeb pressure operator at a unit `u` with inverse `ui`. -/
def reebOp (u ui : R) : R := u + ui - 2

/-- Pressure at the monodromy `σ²` is `(σ - σi)²`. -/
theorem reebOp_sq (σ σi : R) (h1 : σ * σi = 1) (h2 : σi * σ = 1) :
    reebOp (σ * σ) (σi * σi) = (σ - σi) * (σ - σi) := by
  unfold reebOp
  have : (σ - σi) * (σ - σi) = σ * σ + σi * σi - σ * σi - σi * σ := by noncomm_ring
  rw [this, h1, h2, ← one_add_one_eq_two]; abel

/-- Under the Hecke relation `σ² = hσ + 1`, `σ - σi = h` (for central `h`), so the monodromy
pressure is `h²`. -/
theorem reebOp_sq_hecke (σ σi h : R) (hc : ∀ x : R, h * x = x * h)
    (h1 : σ * σi = 1) (h2 : σi * σ = 1) (hecke : σ * σ = h * σ + 1) :
    σ - σi = h ∧ reebOp (σ * σ) (σi * σi) = h * h := by
  have a : σi * (σ * σ) = σ := by rw [← mul_assoc, h2, one_mul]
  have b : σi * (h * σ + 1) = h + σi := by
    rw [mul_add, mul_one, ← mul_assoc, ← hc σi, mul_assoc, h2, mul_one]
  rw [hecke, b] at a
  have hs : σ - σi = h := by
    rw [sub_eq_iff_eq_add]; exact a.symm
  refine ⟨hs, ?_⟩
  rw [reebOp_sq σ σi h1 h2, hs]

/-- `σ² + σi² = 2 + h²` under the Hecke relation. -/
theorem trace_sq_hecke (σ σi h : R) (hc : ∀ x : R, h * x = x * h)
    (h1 : σ * σi = 1) (h2 : σi * σ = 1) (hecke : σ * σ = h * σ + 1) :
    σ * σ + σi * σi = 2 + h * h := by
  obtain ⟨hs, hr⟩ := reebOp_sq_hecke σ σi h hc h1 h2 hecke
  unfold reebOp at hr
  have : σ * σ + σi * σi = (σ * σ + σi * σi - 2) + 2 := by noncomm_ring
  rw [this, hr]; abel

end QOU.FluidDynamics.ReebPressureBraided

namespace QOU.FluidDynamics.ReebPressureBraided

/-- Scalar case over a commutative ring: with `q * qi = 1` and `h = q - qi`, the Reeb pressure at
`q²` is `h²`. -/
theorem reebOp_sq_scalar {S : Type*} [CommRing S] (q qi : S) (h : q * qi = 1) :
    (q ^ 2 + qi ^ 2 - 2 : S) = (q - qi) ^ 2 := by
  linear_combination (2 : S) * h

end QOU.FluidDynamics.ReebPressureBraided
