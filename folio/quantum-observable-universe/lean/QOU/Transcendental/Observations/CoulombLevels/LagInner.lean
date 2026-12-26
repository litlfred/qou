import QOU.Transcendental.Observations.CoulombLevels.RadWtPos

/-!
# CoulombLevels: `lag_inner`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 lag_inner
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLevels

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- **Coulomb orthogonality** of the states of one scale. -/
theorem lag_inner {q : ℝ} (hq : 0 < q) (m n : ℕ) :
    ⟪expL2 hq (X ^ ℓ * lg ℓ q m), expL2 hq (X ^ (ℓ + 1) * lg ℓ q n)⟫
      = if m = n then (radWt ℓ hq n : ℂ) else 0 := by
  rw [inner_expL2, show X ^ ℓ * lg ℓ q m * (X ^ (ℓ + 1) * lg ℓ q n)
    = X ^ (2 * ℓ + 1) * (lg ℓ q m * lg ℓ q n) by ring]
  split_ifs with h
  · rw [h]; rfl
  · rcases lt_or_gt_of_ne h with h | h
    · have := orthogonal (isRadial ℓ hq) (lt_of_le_of_lt (natDegree_lag_le ((ℓ : ℝ) + 1) q m) h)
      rw [← lag_eq_lagA, mul_comm (lag _ _ n)] at this
      exact Complex.ofReal_eq_zero.2 this
    · have := orthogonal (isRadial ℓ hq) (lt_of_le_of_lt (natDegree_lag_le ((ℓ : ℝ) + 1) q n) h)
      rw [← lag_eq_lagA] at this
      exact Complex.ofReal_eq_zero.2 this

end QOU.Transcendental.Observations.CoulombLevels
