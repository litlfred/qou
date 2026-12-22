import QOU.Transcendental.MathlibExt.QGevreyOrder.SlopeKCoeffOrderOne

/-!
# `QGevreyOrder`, step 26 of 41: `slopeKCoeff_order_half`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 slopeKCoeff_order_half
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **The slope-2 case**, `k = 2`: order `½`, level `2`. The first `k` where the
two readings separate, and the level is the one that tracks the slope. -/
theorem slopeKCoeff_order_half (q : ℝ) (hq : 1 < q) :
    Tendsto (fun j : ℕ => 2 * logb q (slopeKCoeff q 2 j) / (((2 : ℝ) * j) ^ 2))
      atTop (𝓝 (1 / 2)) := by
  simpa using slopeKCoeff_order q hq 2 (by norm_num)

end QGevreyOrder
