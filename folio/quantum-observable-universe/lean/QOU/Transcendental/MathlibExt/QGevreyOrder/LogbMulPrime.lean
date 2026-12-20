import QOU.Transcendental.MathlibExt.QGevreyOrder.LogbLeLogb

/-!
# `QGevreyOrder`, step 32 of 41: `logb_mul'`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 logb_mul'
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

theorem logb_mul' {q x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    logb q (x * y) = logb q x + logb q y := by
  unfold logb; rw [Real.log_mul hx hy, add_div]
end Positive

end QGevreyOrder
