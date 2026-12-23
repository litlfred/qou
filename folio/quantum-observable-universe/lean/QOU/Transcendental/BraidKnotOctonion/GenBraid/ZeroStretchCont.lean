/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.ZeroStretch
import Mathlib.Topology.UnitInterval

set_option autoImplicit false

/-!
# The closing squares stretch continuously

The vertices of the squares of `GeomBraid.sLink` (`QOU/BraidsAndKnots/GenBraid/ZeroStretch.lean`)
at stretch `t m` are affine in `t`, so they move continuously in `t ∈ [0, 1]`: the hypothesis of
`PolygonalLink.deltaEquiv_of_preconnected`.

## What is a THEOREM here

* `GeomBraid.sVerts_continuous` — the vertices at stretch `t m` are continuous in `t`.

Archimedean step: T3 sVerts_continuous
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

/-- **The stretched squares move continuously.** -/
theorem sVerts_continuous (m e a : ℝ) :
    Continuous fun t : unitInterval => sVerts (t.1 * m) e a := by
  refine continuous_pi fun j => continuous_pi fun c => ?_
  fin_cases j <;> fin_cases c <;> simp [sVerts, sRect] <;> fun_prop

end GeomBraid

end QOU.MathlibExt.PL
