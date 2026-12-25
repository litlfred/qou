/-
# Mathlib-gap infra: differentiability of `Real.sinc` (bean qou-shrp, step 1)

Mathlib defines `Real.sinc x = if x = 0 then 1 else sin x / x` and proves
`Real.continuous_sinc` and `Real.sinc_zero`, but carries **no**
differentiability or analyticity lemmas for it.  The `qou-shrp` route to
van der Veen's `½` needs `φ = log 2 + log(sinc)` to be `C¹` across `0`, so
those lemmas have to exist.  This file supplies them, sorry-free:

* `hasDerivAt_sinc_zero` — `sinc′(0) = 0` (the removable point);
* `hasDerivAt_sinc` — `sinc′(x) = (x·cos x − sin x)/x²` off `0`;
* `differentiable_sinc` — `sinc` is differentiable everywhere.

Nothing here is QOU-specific; it is stated in Mathlib style and is a
candidate for upstreaming.  Authored under the owner's standing
authorisation to add Mathlib infrastructure rather than route around a gap
("add mathlib infra if needed", 2026-08-11).

The derivative at `0` comes from the slope characterisation plus
`Real.sin_bound`: for `|y| ≤ 1`,

    |slope sinc 0 y| = |sin y − y| / y² ≤ |y|²·(5/96) + |y|/6  →  0,

using `|sin y − y| ≤ |sin y − (y − y³/6)| + |y|³/6`.
-/

import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

namespace QOU.Knot

/-! Archimedean step: T3 `sinc_eventuallyEq`. The remaining 3 statement(s) of this file are one per module in the `SincDeriv/` chain; import `QOU.Transcendental.BraidKnotOctonion.SincDeriv.DifferentiableSinc` for all of them. -/

open Real Filter Topology

/-- Off the origin, `sinc` agrees with `sin x / x` on a neighbourhood. -/
theorem sinc_eventuallyEq {x : ℝ} (hx : x ≠ 0) :
    Real.sinc =ᶠ[𝓝 x] fun y => Real.sin y / y := by
  filter_upwards [isOpen_ne.mem_nhds hx] with y hy
  simp [Real.sinc, hy]


end QOU.Knot
  have h54 : |y| ^ 5 / 100 ≤ |y| ^ 4 * (5 / 96) := by
    have h45 : |y| ^ 5 ≤ |y| ^ 4 := pow_le_pow_of_le_one (abs_nonneg y) hy1' (by norm_num)
    nlinarith [pow_nonneg (abs_nonneg y) 4]
