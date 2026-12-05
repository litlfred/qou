import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Tactic

/-!
# The full unit-coefficient jet tower belongs to the generator alone

Thread "Derive the E₀ tower sum and filament length" (M4), Dec 5 2026. Companion to
`QOU.Nuclear.TowerFactorStructure` (PR #11633). Over any commutative ring `R`.

A jet tower in the step `ℏ` is a formal power series `S = Σ cₙ ℏⁿ`. "Every level populated with
coefficient 1" is `∀ n, cₙ = 1`. `unitTower_iff`: this holds **iff** `S·(1 − ℏ) = 1`, i.e. iff
`S` is the inverse of `1 − ℏ`. Since `q·(1 − ℏ_q) = 1` (`def:q-step`: `q⁻¹ + Δ₋ = 1`), the
generator `q` is the one element whose `ℏ_q`-jet tower is full with unit coefficients. So the
attribution "the E₀ tower is `q`'s" is forced by the full-tower ruling together with unit
coefficients: no other element (class mass `[4]/q³`, rewrite share `f`, any power `q^k` with
`k ≠ 1`) has that tower.

`unitTower_unique`: two series with that property are equal.
-/

set_option autoImplicit false

namespace QOU.Nuclear.TowerGeneratorUniqueness

open PowerSeries

variable {R : Type*} [CommRing R]

/-- The unit-coefficient tower `Σ ℏⁿ`. -/
noncomputable def unitTower : PowerSeries R := invUnitsSub (1 : Rˣ)

theorem coeff_unitTower (n : ℕ) : coeff n (unitTower : PowerSeries R) = 1 := by
  simp [unitTower, coeff_invUnitsSub]

theorem unitTower_mul : (unitTower : PowerSeries R) * (1 - X) = 1 := by
  have := invUnitsSub_mul_sub (1 : Rˣ)
  simpa [unitTower] using this

/-- **Full unit tower iff inverse of `1 − ℏ`.** -/
theorem unitTower_iff (S : PowerSeries R) :
    (∀ n, coeff n S = 1) ↔ S * (1 - X) = 1 := by
  constructor
  · intro h
    have : S = unitTower := by
      ext n; rw [h n, coeff_unitTower]
    rw [this]; exact unitTower_mul
  · intro h n
    have hS : S = unitTower := by
      calc S = S * ((1 - X) * unitTower) := by
              rw [mul_comm (1 - X), unitTower_mul, mul_one]
        _ = (S * (1 - X)) * unitTower := by ring
        _ = unitTower := by rw [h, one_mul]
    rw [hS, coeff_unitTower]

/-- Uniqueness: two full unit towers coincide. -/
theorem unitTower_unique (S T : PowerSeries R) (hS : ∀ n, coeff n S = 1)
    (hT : ∀ n, coeff n T = 1) : S = T := by
  ext n; rw [hS n, hT n]

/-- The square `q²` does not have a unit tower: its coefficient at level 1 is `2`. Stated as:
`unitTower²` has coefficient `2` at `n = 1`, so in characteristic `≠ 2` it is not a unit tower. -/
theorem coeff_one_unitTower_sq : coeff 1 ((unitTower : PowerSeries R) ^ 2) = 2 := by
  rw [sq, coeff_mul, Finset.Nat.antidiagonal_succ]
  simp [coeff_unitTower]

/-! ## The step is forced, and with it the `q ↦ −q` breaking

If `q` has the full unit tower in a step `s`, then `q·(1 − s) = 1` (`unitTower_iff`), so
`s = 1 − q⁻¹ = ℏ_q` (`step_forced`). The step is not a choice. Since `ℏ_{−q} = 1 + q⁻¹ ≠ ±ℏ_q`,
the θ-breaking of the tower factor (`TowerFactorStructure.towerFactor_not_theta_homogeneous`) is
forced by the full-tower ruling plus unit coefficients.
-/

theorem step_forced {K : Type*} [Field K] {q s : K} (h : q * (1 - s) = 1) : s = 1 - q⁻¹ := by
  have hq : q ≠ 0 := by rintro rfl; simp at h
  field_simp
  linear_combination -h

end QOU.Nuclear.TowerGeneratorUniqueness
