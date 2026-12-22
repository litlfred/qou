import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Transcendental.Nuclear.PressureRadiusGrowth.Lam0Anti
import Mathlib.Tactic
import QOU.Core.PressureRadiusGrowth

/-!
# `PressureRadiusGrowth`, step 3 of 6: `lam0_le_boundary`

Split from `QOU.Transcendental.Nuclear.PressureRadiusGrowth` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lam0_le_boundary
-/

set_option linter.unusedSectionVars false
namespace QOU.Nuclear.PressureRadiusGrowth
open Finset
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- **Test-vector bound.** `λ₀(S) ≤ ∂(S)/|S|`. -/
theorem lam0_le_boundary (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) {S : Finset V}
    (hS : S.Nonempty) : lam0 w S ≤ boundary w S / S.card :=
  csInf_le (bddBelow_rayleighSet w hw S) (mem_rayleighSet_ind w hS)
end QOU.Nuclear.PressureRadiusGrowth
