import QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.TwoChannelTotalBindingFloor

/-!
# `TwoChannelTotalBindingFloor`, step 2 of 5: `t_odd_rescaling_preserves_total`

Split from `QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 t_odd_rescaling_preserves_total
-/


namespace QOU.QBeta

open Real


/-- **A T-odd rescaling cannot move the total.** Sending `(μ₊, μ₋) ↦ (μ₊·t,
μ₋/t)` leaves `B₊ + B₋` exactly where it was, because the two `log t`
contributions enter with opposite signs and cancel.

The ribbon twist is the case `t = q^f`, so this says the total binding is
**independent of the framing** — the quantity is blind to the one parameter the
twist route had to offer. -/
theorem t_odd_rescaling_preserves_total {α μp μm t : ℝ}
    (hp : μp ≠ 0) (hm : μm ≠ 0) (ht : t ≠ 0) :
    (-α * Real.log (μp * t)) + (-α * Real.log (μm / t))
      = (-α * Real.log μp) + (-α * Real.log μm) := by
  rw [Real.log_mul hp ht, Real.log_div hm ht]
  ring


end QOU.QBeta
