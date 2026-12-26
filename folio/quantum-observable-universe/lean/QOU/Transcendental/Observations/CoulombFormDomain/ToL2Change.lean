import QOU.Transcendental.Observations.CoulombFormDomain.ChangeCore

/-!
# CoulombFormDomain: `toL2_change`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 toL2_change
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem toL2_change (hκ : κ ≠ 0) {κ' : ℝ} (hκ' : κ' ≠ 0) (β' : ℝ) (w : formSpace ℓ β κ) :
    toL2 ℓ β' κ' (change hκ β' κ' w) = toL2 ℓ β κ w := by
  have h1 : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  have h2 : (κ' : ℂ) ≠ 0 := by exact_mod_cast hκ'
  rw [toL2_apply, toL2_apply]
  show (κ'⁻¹ : ℂ) • (changePair β κ β' κ' (w : Pair)).snd = _
  rw [changePair_snd, smul_smul]
  congr 1; push_cast; field_simp

end QOU.Transcendental.Observations.CoulombFormDomain
