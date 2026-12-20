import QOU.Transcendental.MathlibExt.QGevreyOrder.IsQGevreyLevelIffOrder

/-!
# `QGevreyOrder`, step 14 of 41: `isQGevreyLevel_of_order`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 isQGevreyLevel_of_order
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- A sequence of order `s ≠ 0` has level `1/s`. -/
theorem isQGevreyLevel_of_order {q s : ℝ} {a : ℕ → K} (hs : s ≠ 0)
    (h : IsQGevreyOrder q s a) : IsQGevreyLevel q s⁻¹ a := by
  rw [IsQGevreyLevel, inv_inv]
  exact h

end QGevreyOrder
