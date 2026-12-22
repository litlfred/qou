import QOU.Transcendental.MathlibExt.QGevreyOrder.QSquareGaussianOrderTwo

/-!
# `QGevreyOrder`, step 17 of 41: `qSquare_gaussian_level_half`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 qSquare_gaussian_level_half
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **`q^{n²}` has q-Gevrey LEVEL ½.** Same fact as
`qSquare_gaussian_order_two`, said in RSZ's other word. So
`QOU.Mass.C1FormalSolutionGrowth`'s "q-Gevrey-½ divergence" **is correct RSZ
terminology** — it is the *level*. It is simply not the quantity
`IsQGevreyOrder` measures. -/
theorem qSquare_gaussian_level_half (q : ℝ) (hq : 1 < q) :
    IsQGevreyLevel q (1 / 2) (fun n : ℕ => q ^ ((n : ℝ) ^ 2)) := by
  rw [IsQGevreyLevel, show ((1:ℝ) / 2)⁻¹ = 2 by norm_num]
  exact qSquare_gaussian_order_two q hq

end QGevreyOrder
