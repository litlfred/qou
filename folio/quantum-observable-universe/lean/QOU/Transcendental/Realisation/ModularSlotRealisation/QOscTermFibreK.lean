import QOU.Transcendental.Realisation.ModularSlotRealisation
import Mathlib.LinearAlgebra.Prod
import QOU.Core.ModularSlotWeight
import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DeltaEqDeltaB3

/-!
# `ModularSlotRealisation`, step 2 of 6: `qOscTerm_fibre_k`

Split from `QOU.Transcendental.Realisation.ModularSlotRealisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qOscTerm_fibre_k
-/

set_option autoImplicit false


namespace QOU.Transcendental.Realisation.ModularSlotRealisation

open Real MeasureTheory
open QOU.Archimedean.FormCMasslessBoseLine
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Core.ModularSlotWeight


/-- Fibre over `k`: one factor's log. -/
theorem qOscTerm_fibre_k {x p : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) (hp0 : 0 ≤ p) (hp1 : p < 1)
    (k : ℕ) : HasSum (fun n : ℕ => qOscTerm x p (k, n)) (-Real.log (1 - x * p ^ k)) := by
  have hxp : 0 ≤ x * p ^ k := mul_nonneg hx0 (pow_nonneg hp0 k)
  have hxp1 : x * p ^ k < 1 :=
    lt_of_le_of_lt (mul_le_of_le_one_right hx0 (pow_le_one₀ hp0 hp1.le)) hx1
  have h := Real.hasSum_pow_div_log_of_abs_lt_one (x := x * p ^ k)
    (by rw [abs_of_nonneg hxp]; exact hxp1)
  show HasSum (fun n : ℕ => (x * p ^ k) ^ (n + 1) / ((n : ℝ) + 1)) _
  exact h


end QOU.Transcendental.Realisation.ModularSlotRealisation
