import QOU.Transcendental.MathlibExt.QGevreyOrder.IsQGevreyLevelOfOrder

/-!
# `QGevreyOrder`, step 15 of 41: `level_unique`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 level_unique
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **Level is a well-defined invariant** for nonzero levels, from `order_unique`. -/
theorem level_unique {q d e : ℝ} {a : ℕ → K} (hd : d ≠ 0) (he : e ≠ 0)
    (hdl : IsQGevreyLevel q d a) (hel : IsQGevreyLevel q e a) : d = e := by
  have := order_unique hdl hel
  field_simp at this
  linarith

end QGevreyOrder
