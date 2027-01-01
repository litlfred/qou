import Mathlib.Tactic

/-!
# QOU.Nuclear.ClockRateReebStep — which clock rates keep the Reeb contraction a Reeb derivation

The canonical Hamiltonian (`def:categorical-hamiltonian`) scales the Reeb contraction by a clock rate `ω` in the ground
ring. A Reeb step `φ_u` multiplies weight `n` by `u ^ n`, so its derivation `ξ_u = φ_u − id` multiplies weight `n` by
`u ^ n − 1` (`def:categorical-reeb-derivation`). Iterates of a step are steps (`φ_u ^ k = φ_{u ^ k}`), but a scaled
derivation `ω ξ_u` is in general not the derivation of any step.

* `scaled_is_step_iff`: if `u ≠ 1` and weights `1` and `2` both occur, then `ω ξ_u` agrees with the derivation of some
  step `ξ_{u'}` on them exactly when `ω = 0` (and `u' = 1`) or `ω = 1` (and `u' = u`).
* `unit_momentum_rate_off_step`: the rate `ω = 1 − a₁/(2a₂)` of the unit canonical momentum `Π = 2a₂`, written without
  division as `2 a₂ ω = 2 a₂ − a₁`, is one of these only if `a₁ = 0` or `a₁ = 2 a₂`.

So the definitions on main single out `ω ∈ {0, 1}` once one asks that the physical clock rate be the rate of an actual
Reeb step. That request is a premise; it is not stated on main. Over a commutative domain, no division, no measured value.
-/

namespace QOU.Nuclear.ClockRateReebStep

variable {R : Type*} [CommRing R] [IsDomain R]

/-- The scaled derivation `ω ξ_u` equals the derivation of the step `φ_{u'}` on weights `1` and `2` exactly when
`(ω, u') = (0, 1)` or `(1, u)`. -/
theorem scaled_is_step_iff (u u' ω : R) (hu : u ≠ 1) :
    (ω * (u - 1) = u' - 1 ∧ ω * (u ^ 2 - 1) = u' ^ 2 - 1) ↔
      ((ω = 0 ∧ u' = 1) ∨ (ω = 1 ∧ u' = u)) := by
  have hu1 : u - 1 ≠ 0 := sub_ne_zero.mpr hu
  constructor
  · rintro ⟨h1, h2⟩
    -- (u' - 1)(u' + 1) = ω (u - 1)(u + 1) and u' - 1 = ω (u - 1) give ω (u - 1)(u' - u) = 0.
    have key : ω * (u - 1) * (u' - u) = 0 := by linear_combination (u' + 1) * h1 - h2
    rcases mul_eq_zero.mp key with h | h
    · rcases mul_eq_zero.mp h with h0 | h0
      · left; refine ⟨h0, ?_⟩; rw [h0] at h1; linear_combination -h1
      · exact absurd h0 hu1
    · right
      have hu' : u' = u := by linear_combination h
      refine ⟨?_, hu'⟩
      rw [hu'] at h1
      have : (ω - 1) * (u - 1) = 0 := by linear_combination h1
      rcases mul_eq_zero.mp this with h0 | h0
      · linear_combination h0
      · exact absurd h0 hu1
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> constructor <;> ring

omit [IsDomain R] in
/-- The unit canonical momentum `Π = 2 a₂` has rate `ω` with `2 a₂ ω = 2 a₂ − a₁`. That rate is `0` or `1` only when
`a₁ = 2 a₂` or `a₁ = 0`. -/
theorem unit_momentum_rate_off_step (a₂ a₁ ω : R) (hω : 2 * a₂ * ω = 2 * a₂ - a₁) :
    (ω = 0 ∨ ω = 1) → (a₁ = 2 * a₂ ∨ a₁ = 0) := by
  rintro (h | h)
  · left; rw [h] at hω; linear_combination hω
  · right; rw [h] at hω; linear_combination hω

omit [IsDomain R] in
/-- The velocity form `L₂ − L₀` is the canonical Hamiltonian at rate `ω = 1`, that is at `Π = 2 a₂ + a₁`:
`Π ω − (a₂ ω² + a₁ ω + a₀) = a₂ − a₀`. -/
theorem rate_one_is_velocity_form (a₂ a₁ a₀ : R) :
    (2 * a₂ + a₁) * 1 - (a₂ * 1 ^ 2 + a₁ * 1 + a₀) = a₂ - a₀ := by ring

end QOU.Nuclear.ClockRateReebStep
