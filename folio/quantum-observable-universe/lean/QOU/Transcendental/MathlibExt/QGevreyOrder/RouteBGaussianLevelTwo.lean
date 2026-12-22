import QOU.Transcendental.MathlibExt.QGevreyOrder.QSquareGaussianLevelHalf

/-!
# `QGevreyOrder`, step 18 of 41: `routeB_gaussian_level_two`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 routeB_gaussian_level_two
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **`q^{m²/4}` has q-Gevrey LEVEL 2.** The Route-B kernel's `½` is an
*order*; its level is `2`. -/
theorem routeB_gaussian_level_two (q : ℝ) (hq : 1 < q) :
    IsQGevreyLevel q 2 (fun n : ℕ => q ^ ((n : ℝ) ^ 2 / 4)) := by
  rw [IsQGevreyLevel, show (2:ℝ)⁻¹ = 1 / 2 by norm_num]
  exact routeB_gaussian_order_half q hq

end QGevreyOrder
