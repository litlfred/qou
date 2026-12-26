import QOU.Transcendental.Observations.CoulombLevels.CoreDefect

/-!
# CoulombLevels: `eigen_defect`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 eigen_defect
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

/-- An eigenvector for `s⁻¹` solves `(1 − s K) e = 0`. -/
theorem eigen_defect {s : ℝ} (hs : s ≠ 0) {e : formSpace ℓ β κ}
    (he : green (toL2 ℓ β κ) e = s⁻¹ • e) : e - s • green (toL2 ℓ β κ) e = 0 := by
  rw [he, smul_smul, mul_inv_cancel₀ hs, one_smul, sub_self]

end QOU.Transcendental.Observations.CoulombLevels
