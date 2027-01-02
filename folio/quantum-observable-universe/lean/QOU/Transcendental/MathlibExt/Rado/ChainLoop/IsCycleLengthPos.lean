/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsCycleGetElemSucc

/-!
# The boundary loop of a cycle of arcs: `IsCycle.length_pos`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `IsCycle.length_pos`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

/-! ### The loop -/

omit hs in
theorem IsCycle.length_pos {ds : List (E × Bool)} (h : IsCycle p ds) : 0 < ds.length := by
  cases ds with
  | nil => exact h.elim
  | cons _ _ => simp

end Chain

end MathlibExt.Rado
