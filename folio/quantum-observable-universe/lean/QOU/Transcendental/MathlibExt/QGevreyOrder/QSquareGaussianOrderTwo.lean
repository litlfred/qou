import QOU.Transcendental.MathlibExt.QGevreyOrder.LevelUnique

/-!
# `QGevreyOrder`, step 16 of 41: `qSquare_gaussian_order_two`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 qSquare_gaussian_order_two
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **`q^{n²}` has q-Gevrey order 2** (and hence level `½`).

Stated because two files in this corpus attach the number `½` to `q^{m²/4}` and
to `q^{n²}`, which are reciprocal:

* `routeB_gaussian_order_half` (above) — growth `q^{m²/4}`, **order** `½`.
* `QOU.Mass.C1FormalSolutionGrowth` — growth `q^{n²}` for the C1 `∞`-side
  formal solution, docstring "the q-Gevrey-½ divergence" — that `½` is the
  **level** (RSZ §1.3.2), i.e. order `2`.

`IsQGevreyOrder q s a` is `‖aₙ‖ ∼ Cⁿ q^{s n²/2}`, which is RSZ's *order*
verbatim, so `q^{n²}` forces `s = 2`. Neither file wrote a wrong number; they
wrote **different quantities** under one word. See
`routeB_and_c1Inf_are_reciprocal` for what that leaves open, and the
level section above for the RSZ citations. -/
theorem qSquare_gaussian_order_two (q : ℝ) (hq : 1 < q) :
    IsQGevreyOrder q 2 (fun n : ℕ => q ^ ((n : ℝ) ^ 2)) := by
  have hfun : (fun n : ℕ => q ^ ((n : ℝ) ^ 2))
      = (fun n : ℕ => q ^ ((2 : ℝ) * (n : ℝ) ^ 2 / 2)) := by
    funext n; congr 1; ring
  rw [hfun]
  exact order_of_rpow_gaussian q 2 hq

end QGevreyOrder
