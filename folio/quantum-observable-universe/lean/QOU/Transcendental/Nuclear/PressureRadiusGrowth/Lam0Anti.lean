import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import Mathlib.Tactic
import QOU.Core.PressureRadiusGrowth

/-!
# `PressureRadiusGrowth`, step 2 of 6: `lam0_anti`

Split from `QOU.Transcendental.Nuclear.PressureRadiusGrowth` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lam0_anti
-/

set_option linter.unusedSectionVars false
namespace QOU.Nuclear.PressureRadiusGrowth
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- **Domain monotonicity.** Adding sites never raises the lowest grounded mode. -/
theorem lam0_anti (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) {S T : Finset V}
    (hS : S.Nonempty) (h : S ⊆ T) : lam0 w T ≤ lam0 w S :=
  csInf_le_csInf (bddBelow_rayleighSet w hw T) ⟨_, mem_rayleighSet_ind w hS⟩
    (rayleighSet_mono w h)
end QOU.Nuclear.PressureRadiusGrowth
