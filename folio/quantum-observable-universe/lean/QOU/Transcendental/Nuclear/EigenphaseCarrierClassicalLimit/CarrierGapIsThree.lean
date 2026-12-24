import QOU.Transcendental.Nuclear.EigenphaseCarrierClassicalLimit.DeltaLIsNotACarrier
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# `EigenphaseCarrierClassicalLimit`, step 4 of 4: `carrier_gap_is_three`

Split from `QOU.Transcendental.Nuclear.EigenphaseCarrierClassicalLimit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 carrier_gap_is_three
-/

set_option autoImplicit false


namespace QOU.QBeta


/-- The gap is exactly `3`, the distance between the identity's character and a
three-cycle's in `χ^{(2,1)}` — so the exclusion is a character-table fact. -/
theorem carrier_gap_is_three :
    2 * Real.cos 0 - 2 * Real.cos (2 * Real.pi / 3) = 3 := by
  rw [two_cos_two_pi_div_three, carrier_trace_at_classical_point]
  norm_num


end QOU.QBeta
