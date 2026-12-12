import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Two-body reduction: the reduced-mass factor is an algebraic identity (generic field, §7c)

Classical Hamilton-function algebra, no braid input, no measured value.
Kinetic energy of two bodies splits into centre-of-mass and relative parts.
Consequently the scale `Ry∞ · μ/m_e` of a two-body Coulomb ladder carries the factor
`rm = M/(m_e+M) = 1/(1+m_e/M)` used by `HydrogenBohrLadderClass`.

Scope: this proves only the algebra. That the electron-nucleus system is governed by the
two-body quadratic kinetic form with these masses is NOT derived here (it is the premise of
`HydrogenBohrLadderClass`). Masses are arguments; none is derived.

See also PR 13813 (`QOU.Observations.ReducedMassFromNetwork`): it proves mu is the series
conductance of two edge weights and states the premise that inertia is an edge weight as the
Conditional class `InertiaIsEdgeWeight` (no instance). That is the candidate source of the
two-body kinetic form assumed here; it is not imported because it is not on this branch.
-/

namespace QOU.Observations.TwoBodyReducedMass

variable {R : Type*} [Field R]

/-- Reduced mass. -/
def mu (m₁ m₂ : R) : R := m₁ * m₂ / (m₁ + m₂)

/-- Kinetic energy splits into centre-of-mass and relative parts. -/
theorem kinetic_split (m₁ m₂ p₁ p₂ : R) (h : m₁ + m₂ ≠ 0) (h1 : m₁ ≠ 0) (h2 : m₂ ≠ 0) :
    p₁ ^ 2 / (2 * m₁) + p₂ ^ 2 / (2 * m₂)
      = (p₁ + p₂) ^ 2 / (2 * (m₁ + m₂))
        + ((m₂ * p₁ - m₁ * p₂) / (m₁ + m₂)) ^ 2 / (2 * mu m₁ m₂) := by
  unfold mu
  have : m₁ * m₂ / (m₁ + m₂) ≠ 0 := div_ne_zero (mul_ne_zero h1 h2) h
  field_simp
  ring

/-- Relative to the electron mass, the reduced mass is `M/(m_e+M)` times `m_e`. -/
theorem mu_over_electron (me M : R) (h : me + M ≠ 0) (hme : me ≠ 0) :
    mu me M / me = 1 / (1 + me / M) ∨ M = 0 := by
  by_cases hM : M = 0
  · exact Or.inr hM
  · left
    have h' : M + me ≠ 0 := by rwa [add_comm]
    unfold mu
    field_simp
    rw [add_comm M me]

end QOU.Observations.TwoBodyReducedMass
