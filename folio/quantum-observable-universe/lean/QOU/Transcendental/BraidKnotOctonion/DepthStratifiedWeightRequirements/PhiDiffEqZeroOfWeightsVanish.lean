import QOU.Transcendental.BraidKnotOctonion.DepthStratifiedWeightRequirements
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `DepthStratifiedWeightRequirements`, step 2 of 2: `phiDiff_eq_zero_of_weights_vanish`

Split from `QOU.Transcendental.BraidKnotOctonion.DepthStratifiedWeightRequirements` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phiDiff_eq_zero_of_weights_vanish
-/


namespace QOU.BraidKnot.DepthWeightReq

open Finset
variable {ι : Type*}


/-- Corollary of the above at the observable level: a stratum on which the
weights vanish contributes nothing to the binding, so no choice of
distinguished knot at that depth can change anything. -/
theorem phiDiff_eq_zero_of_weights_vanish (s : Finset ι) (w mf ma c : ι → ℝ)
    (hw : ∀ l ∈ s, w l = 0) :
    phi s w mf c - phi s w ma c = 0 := by
  rw [phi_eq_zero_of_weights_vanish s w mf c hw,
    phi_eq_zero_of_weights_vanish s w ma c hw, sub_self]


end QOU.BraidKnot.DepthWeightReq
