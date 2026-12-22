import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Transcendental.Nuclear.PressureRadiusGrowth.RadiusMono
import Mathlib.Tactic
import QOU.Core.PressureRadiusGrowth

/-!
# `PressureRadiusGrowth`, step 6 of 6: `coulomb_anti`

Split from `QOU.Transcendental.Nuclear.PressureRadiusGrowth` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 coulomb_anti
-/

set_option linter.unusedSectionVars false
namespace QOU.Nuclear.PressureRadiusGrowth
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Conditional on `PressureCellRadius`: a Coulomb energy `K/R` with `K ≥ 0` falls as sites are
added. -/
theorem coulomb_anti [h : PressureCellRadius V] {S T : Finset V} (hS : S.Nonempty) (hST : S ⊆ T)
    (hT : 0 < lam0 h.w T) (hq : h.q ≠ 0) (K : ℝ) (hK : 0 ≤ K) :
    K / h.radius T ≤ K / h.radius S := by
  have hRS : 0 < h.radius S := by
    rw [h.radius_eq]
    have hS0 : 0 < lam0 h.w S := lt_of_lt_of_le hT (lam0_anti h.w h.w_nonneg hS hST)
    have hq2 : 0 < h.q ^ 2 := by positivity
    exact div_pos (mul_pos hq2 h.lpi_pos) (Real.sqrt_pos.mpr hS0)
  exact div_le_div_of_nonneg_left hK hRS (radius_mono hS hST hT)

end QOU.Nuclear.PressureRadiusGrowth
