import Mathlib.Tactic

/-!
# QOU.Nuclear.IsospinChannelGapRate — the two-nucleon isospin gap at every clock rate

`TwoNucleonHamiltonianLevels` reads the canonical Hamiltonian of two nucleons on one level in terms of
`A = (1 − q⁻¹) c f` (the Reeb part, `L₂ = A²`) and `u = q⁻¹ v` (the value of `N` on the level, `L₀ = u²`), with the
cross term `L₁ = 2 A u`. Its two columns are the clock rate one (`L₂ − L₀`) and the unit momentum (`Π = 2 L₂`).

* `canonical_at_rate`: at clock rate `ω`, that is momentum `Π = 2 A² ω + 2 A u`, the canonical value is
  `Π ω − (A² ω² + 2 A u ω + u²) = A² ω² − u²`.
* `rate_one` and `unit_momentum`: the two columns of the two-nucleon audit are `ω = 1` and `2 A ω = 2 A − 2 u`.

Isospin zero has `A = u = 0` (`TwoNucleonHamiltonianLevels.isospin_zero`), so the channel gap of one contact at rate `ω`
is `A² ω² − u²`. Since `A` is of order `x³` and `u` of order `x` in `x = ln q`, an isospin gap of order one needs
`A ω` of order one, a clock rate of order `x⁻³`. Over a commutative ring, no division, no measured value.
-/

namespace QOU.Nuclear.IsospinChannelGapRate

variable {R : Type*} [CommRing R]

/-- The canonical Hamiltonian at clock rate `ω` on one two-nucleon level. -/
theorem canonical_at_rate (A u ω : R) :
    (2 * A ^ 2 * ω + 2 * A * u) * ω - (A ^ 2 * ω ^ 2 + 2 * A * u * ω + u ^ 2) = A ^ 2 * ω ^ 2 - u ^ 2 := by
  ring

/-- Clock rate one gives the velocity form `L₂ − L₀ = A² − u²`. -/
theorem rate_one (A u : R) :
    (2 * A ^ 2 * 1 + 2 * A * u) * 1 - (A ^ 2 * 1 ^ 2 + 2 * A * u * 1 + u ^ 2) = A ^ 2 - u ^ 2 := by
  ring

/-- The unit momentum `Π = 2 A²` has rate `ω` with `A ω = A − u` (when `A` is not a zero divisor), and there the canonical
value is `A² − 2 A u`, the momentum form of `TwoNucleonHamiltonianLevels`. -/
theorem unit_momentum (A u ω : R) (h : A * ω = A - u) :
    A ^ 2 * ω ^ 2 - u ^ 2 = A ^ 2 - 2 * A * u := by
  have : A ^ 2 * ω ^ 2 = (A - u) ^ 2 := by rw [← h]; ring
  rw [this]; ring

end QOU.Nuclear.IsospinChannelGapRate
