import QOU.Transcendental.Observations.CoulombLaplace
import QOU.Transcendental.Observations.FormResolution
import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Positive
import QOU.Observations.CoulombSturmian

/-!
# CoulombLevels: `eq_zero_of_lag`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 eq_zero_of_lag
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

/-- An element orthogonal to all `r^ℓ e^{−qr} lag_n` is zero. -/
theorem eq_zero_of_lag {q : ℝ} (hq : 0 < q) {y : L2}
    (h : ∀ n, ⟪expL2 hq (X ^ ℓ * lg ℓ q n), y⟫ = 0) : y = 0 := by
  refine eq_zero_of_inner hq ℓ fun Q => ?_
  refine lag_induction ℓ (M := fun Q => ⟪expL2 hq (X ^ ℓ * Q), y⟫ = 0)
    (by positivity : 2 * q ≠ 0).isUnit ?_ ?_ ?_ h Q
  · have := expL2_smul hq 0 (0 : ℝ[X])
    simp only [mul_zero, Complex.ofReal_zero, zero_smul] at this
    simp [this]
  · intro P Q hP hQ
    show ⟪expL2 hq (X ^ ℓ * (P + Q)), y⟫ = 0
    rw [mul_add, expL2_add, inner_add_left, hP, hQ, add_zero]
  · intro a P hP
    show ⟪expL2 hq (X ^ ℓ * (C a * P)), y⟫ = 0
    rw [show X ^ ℓ * (C a * P) = C a * (X ^ ℓ * P) by ring, expL2_smul,
      inner_smul_left, hP, mul_zero]

end QOU.Transcendental.Observations.CoulombLevels
