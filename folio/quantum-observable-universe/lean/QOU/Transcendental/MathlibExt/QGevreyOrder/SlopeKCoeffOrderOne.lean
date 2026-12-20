import QOU.Transcendental.MathlibExt.QGevreyOrder.SlopeKCoeffOrder

/-!
# `QGevreyOrder`, step 25 of 41: `slopeKCoeff_order_one`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 slopeKCoeff_order_one
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **The slope-1 (q-Euler / Tshakaloff) case**, `k = 1`: order `1`, level `1`.
The two readings agree here — this is the degenerate touchstone. -/
theorem slopeKCoeff_order_one (q : ℝ) (hq : 1 < q) :
    Tendsto (fun j : ℕ => 2 * logb q (slopeKCoeff q 1 j) / (((1 : ℝ) * j) ^ 2))
      atTop (𝓝 1) := by
  simpa using slopeKCoeff_order q hq 1 le_rfl

end QGevreyOrder
