/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopInjOn

/-!
# The boundary loop of a cycle of arcs: `isLoop_loop`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `isLoop_loop`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem isLoop_loop {ds : List (E × Bool)} (hc : IsCycle p ds) : IsLoop (loop p ds) :=
  ⟨continuousOn_loop hs hc, by rw [loop_zero hc, loop_one hs hc], loop_injOn hs hc⟩

end Chain

end MathlibExt.Rado
