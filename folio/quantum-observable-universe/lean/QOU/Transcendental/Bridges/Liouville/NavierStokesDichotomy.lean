import QOU.FluidDynamics.ns_obstruction_tower
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue

/-!
# QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy — NS regularity as a number

Owner, 2026-12-04 (Carl, 4:40 PM ET): "also the NS should have similar
formalization ... it is question of transcendental nature of a number. can we
use speculation QOU stuff to make this precise?"

QOU's Navier–Stokes obstruction tower (`QOU.FluidDynamics.ns_obstruction_tower`,
the hypothesis class `NsObstructionTowerContext R`, no instance) says that the
QOU is NS-singular iff some restricted Yekutieli obstruction `res_Σ(κ_n)` is
nonzero. With decidable equality in the coefficient ring (for example `ℚ` or
`ℚ(q)`), that makes **internal global regularity a Π₁ statement**:
`res_Σ(κ_n) = 0` for every `n`. The digit tower then turns it into a number.

## Human-readable statements

Given the obstruction-tower context over a commutative ring `R` with decidable
equality, let `nsNumber = Σ_{n : res_Σ(κ_0) = … = res_Σ(κ_n) = 0} 10^{-n!}`.

* **The QOU is not NS-singular iff `nsNumber` is transcendental**
  (`regular_iff_transcendental`); then it is a Liouville number.
* **The QOU is NS-singular iff `nsNumber` is algebraic, iff it is rational**
  (`singular_iff_isAlgebraic`). The first nonzero obstruction level `n` makes
  `nsNumber` a finite sum ending before `10^{-n!}`.

## Scope (honest)

`is_NS_singular` is the singularity of the **QOU's internal** `q = 1` flow. Its
identification with the classical Navier–Stokes flow on `ℝ³` is the open
Bridge B2 (`QOU/FluidDynamics/q_ns_classical_bridge.lean`), not asserted here.
The context class `NsObstructionTowerContext` has no instance. As with RH and
P vs NP, the encoding moves the difficulty into the digits; it does not remove
it.

Archimedean step: T2 liouvilleStep (imported from `DigitTowerValue`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy

open QOU.FluidDynamics QOU.Core.DigitTower
open QOU.Transcendental.Bridges.Liouville.DigitTowerValue

variable {R : Type*} [CommRing R] [DecidableEq R] [ctx : NsObstructionTowerContext R]

/-- The `n`-th obstruction check: `res_Σ(κ_n) = 0`. -/
def obstructionCheck (n : ℕ) : Bool := decide (ctx.res_sigma n = 0)

variable (R) in
/-- The NS number of the obstruction tower. -/
noncomputable def nsNumber : ℝ := liouvilleValue (piOneDigit (obstructionCheck (R := R)))

theorem not_singular_iff_forall_check :
    ¬ ctx.is_NS_singular ↔ ∀ n, obstructionCheck (R := R) n = true := by
  rw [ns_obstruction_tower]
  simp [obstructionCheck]

/-- **Internal NS regularity is transcendence.** -/
theorem regular_iff_transcendental :
    ¬ ctx.is_NS_singular ↔ Transcendental ℚ (nsNumber R) := by
  rw [not_singular_iff_forall_check]
  exact piOne_iff_transcendental _

/-- **Internal NS blow-up is algebraicity (rationality).** -/
theorem singular_iff_isAlgebraic :
    ctx.is_NS_singular ↔ IsAlgebraic ℚ (nsNumber R) := by
  have h := (regular_iff_transcendental (R := R)).not
  rw [not_not, Transcendental, not_not] at h
  exact h

theorem singular_iff_rational :
    ctx.is_NS_singular ↔ ∃ q : ℚ, nsNumber R = q :=
  singular_iff_isAlgebraic.trans (isAlgebraic_iff_exists_rat _)

end QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy
