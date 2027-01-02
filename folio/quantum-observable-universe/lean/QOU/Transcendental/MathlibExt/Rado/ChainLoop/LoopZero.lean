/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.ContinuousOnLoop
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `loop_zero`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `loop_zero`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

omit hs in
theorem loop_zero {ds : List (E × Bool)} (hc : IsCycle p ds) :
    loop p ds 0 = src p (ds[0]'(hc.length_pos)) := by
  have := loop_lt (p := p) hc.length_pos (le_refl (0 : ℝ)) zero_lt_one
  simpa [orient_zero] using this

end Chain

end MathlibExt.Rado
