import QOU.Transcendental.MathlibExt.QGevreyOrder.OrderUnique

/-!
# `QGevreyOrder`, step 3 of 41: `logb_inv_base`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 logb_inv_base
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- Pointwise: `log_{q⁻¹} x = - log_q x` (holds unconditionally, since
    `log q⁻¹ = -log q` and `x/(-y) = -(x/y)` even when `log q = 0`). -/
theorem logb_inv_base (x : ℝ) (q : ℝ) : logb q⁻¹ x = - logb q x := by
  unfold logb
  rw [Real.log_inv]
  ring

end QGevreyOrder
