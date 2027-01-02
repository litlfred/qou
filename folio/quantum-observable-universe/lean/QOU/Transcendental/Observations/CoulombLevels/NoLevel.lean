import QOU.Transcendental.Observations.CoulombLevels.EigenDefect

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# CoulombLevels: `no_level`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 no_level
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

/-- **No level at energy `Λ ≥ 0`.** -/
theorem no_level (hκ : κ ≠ 0) (hβ : 0 ≤ β) {Λ : ℝ} (hΛ : 0 ≤ Λ) {e : formSpace ℓ β κ}
    (he : green (toL2 ℓ β κ) e = (Λ + (β ^ 2 + κ ^ 2))⁻¹ • e) : e = 0 := by
  have hs : Λ + (β ^ 2 + κ ^ 2) ≠ 0 := by positivity
  refine toL2_injective hκ (CoulombLaplace.eq_zero_of_laplace (ℓ := ℓ) (b := ((ℓ : ℝ) + 1) * β)
    (by positivity) hΛ fun q hq => ?_)
  have h1 : ⟪core ℓ β κ hq 1, e - (Λ + (β ^ 2 + κ ^ 2)) • green (toL2 ℓ β κ) e⟫ = 0 := by
    rw [eigen_defect hs he, inner_zero_right]
  rw [inner_sub_right, ← Complex.coe_smul, inner_smul_right, green_inner, core_inner hκ,
    toL2_core hκ] at h1
  have e1 : X ^ ℓ * hamPoly ℓ β κ q 1
      = X ^ ℓ * (C (2 * ((ℓ : ℝ) + 1) * q - 2 * (((ℓ : ℝ) + 1) * β)) - C (q ^ 2 + Λ) * X)
        + C (Λ + (β ^ 2 + κ ^ 2)) * (X ^ (ℓ + 1) * 1) := by
    simp only [hamPoly, derivative_one, C_sub, C_add, C_mul, C_pow]
    simp; ring
  rw [e1, expL2_add, expL2_smul, inner_add_left, inner_smul_left, Complex.conj_ofReal,
    add_sub_cancel_right] at h1
  exact h1

end QOU.Transcendental.Observations.CoulombLevels
