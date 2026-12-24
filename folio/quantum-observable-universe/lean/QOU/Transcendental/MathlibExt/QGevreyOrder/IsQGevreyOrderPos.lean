import QOU.Transcendental.MathlibExt.QGevreyOrder.NoCancellationOfPos

/-!
# `QGevreyOrder`, step 30 of 41: `isQGevreyOrder_pos`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 isQGevreyOrder_pos
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

/-- Over `ℝ` a **positive** sequence's order can be stated without the norm. -/
theorem isQGevreyOrder_pos {q s : ℝ} {a : ℕ → ℝ} (hpos : ∀ n, 0 < a n) :
    IsQGevreyOrder q s a ↔
      Tendsto (fun n : ℕ => 2 * logb q (a n) / (n : ℝ) ^ 2) atTop (𝓝 s) := by
  have hfun : (fun n : ℕ => 2 * logb q ‖a n‖ / (n : ℝ) ^ 2)
      = fun n : ℕ => 2 * logb q (a n) / (n : ℝ) ^ 2 := by
    funext n; rw [Real.norm_of_nonneg (hpos n).le]
  unfold IsQGevreyOrder
  rw [hfun]
end Positive

end QGevreyOrder
