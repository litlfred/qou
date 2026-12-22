import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Transcendental.Nuclear.PressureRadiusGrowth.CardDivBoundaryLeInvLam0
import Mathlib.Tactic
import QOU.Core.PressureRadiusGrowth

/-!
# `PressureRadiusGrowth`, step 5 of 6: `radius_mono`

Split from `QOU.Transcendental.Nuclear.PressureRadiusGrowth` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 radius_mono
-/

set_option linter.unusedSectionVars false
namespace QOU.Nuclear.PressureRadiusGrowth
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Conditional on `PressureCellRadius`: the Coulomb radius grows with the site set. -/
theorem radius_mono [h : PressureCellRadius V] {S T : Finset V} (hS : S.Nonempty) (hST : S ⊆ T)
    (hT : 0 < lam0 h.w T) : h.radius S ≤ h.radius T := by
  rw [h.radius_eq, h.radius_eq]
  have hle := lam0_anti h.w h.w_nonneg hS hST
  have hsT : 0 < Real.sqrt (lam0 h.w T) := Real.sqrt_pos.mpr hT
  have hsle : Real.sqrt (lam0 h.w T) ≤ Real.sqrt (lam0 h.w S) := Real.sqrt_le_sqrt hle
  have hc : 0 ≤ h.q ^ 2 * h.lpi := mul_nonneg (sq_nonneg _) h.lpi_pos.le
  exact div_le_div_of_nonneg_left hc hsT hsle
end QOU.Nuclear.PressureRadiusGrowth
