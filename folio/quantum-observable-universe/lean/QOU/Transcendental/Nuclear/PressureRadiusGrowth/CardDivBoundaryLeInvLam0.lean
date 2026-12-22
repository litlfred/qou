import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Transcendental.Nuclear.PressureRadiusGrowth.Lam0LeBoundary
import Mathlib.Tactic
import QOU.Core.PressureRadiusGrowth

/-!
# `PressureRadiusGrowth`, step 4 of 6: `card_div_boundary_le_inv_lam0`

Split from `QOU.Transcendental.Nuclear.PressureRadiusGrowth` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 card_div_boundary_le_inv_lam0
-/

set_option linter.unusedSectionVars false
namespace QOU.Nuclear.PressureRadiusGrowth
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- **Surface-to-volume bound on the pressure radius.** `R_Q² = 1/λ₀ ≥ |S|/∂(S)`. -/
theorem card_div_boundary_le_inv_lam0 (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j)
    {S : Finset V} (hS : S.Nonempty) (hpos : 0 < lam0 w S) :
    (S.card : ℝ) / boundary w S ≤ 1 / lam0 w S := by
  have h := one_div_le_one_div_of_le hpos (lam0_le_boundary w hw hS)
  rwa [one_div_div] at h
end QOU.Nuclear.PressureRadiusGrowth
