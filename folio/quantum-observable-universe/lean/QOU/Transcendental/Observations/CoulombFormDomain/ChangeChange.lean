import QOU.Transcendental.Observations.CoulombFormDomain.ToL2Change

/-!
# CoulombFormDomain: `change_change`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 change_change
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

theorem change_change (hκ : κ ≠ 0) {κ' : ℝ} (hκ' : κ' ≠ 0) (β' : ℝ) (w : formSpace ℓ β κ) :
    change hκ' β κ (change hκ β' κ' w) = w := by
  rw [← sub_eq_zero]
  refine toL2_injective hκ ?_
  rw [map_sub, toL2_change hκ' hκ, toL2_change hκ hκ', sub_self]

end QOU.Transcendental.Observations.CoulombFormDomain
