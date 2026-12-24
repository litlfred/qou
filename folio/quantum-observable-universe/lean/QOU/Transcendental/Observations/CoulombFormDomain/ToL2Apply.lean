import QOU.Transcendental.Observations.CoulombFormDomain.GradientMem

/-!
# CoulombFormDomain: `toL2_apply`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 toL2_apply
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- `u` for the element `(x, κ u)`. -/
noncomputable def toL2 (ℓ : ℕ) (β κ : ℝ) : formSpace ℓ β κ →L[ℂ] L2 :=
  (κ⁻¹ : ℂ) • sndL.comp (formSpace ℓ β κ).subtypeL

theorem toL2_apply (w : formSpace ℓ β κ) : toL2 ℓ β κ w = (κ⁻¹ : ℂ) • (w : Pair).snd := by
  rfl

end QOU.Transcendental.Observations.CoulombFormDomain
