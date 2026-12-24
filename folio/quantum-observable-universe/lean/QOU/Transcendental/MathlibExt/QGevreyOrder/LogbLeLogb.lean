import QOU.Transcendental.MathlibExt.QGevreyOrder.IsQGevreyOrderPos

/-!
# `QGevreyOrder`, step 31 of 41: `logb_le_logb`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 logb_le_logb
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

theorem logb_le_logb {q : ℝ} (hq : 1 < q) {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) :
    logb q x ≤ logb q y :=
  div_le_div_of_nonneg_right (Real.log_le_log hx hxy) (Real.log_pos hq).le
end Positive

end QGevreyOrder
