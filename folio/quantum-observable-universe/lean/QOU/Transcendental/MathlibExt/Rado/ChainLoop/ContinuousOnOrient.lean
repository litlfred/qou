/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.OrientOne

/-!
# The boundary loop of a cycle of arcs: `continuousOn_orient`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `continuousOn_orient`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem continuousOn_orient (d : E × Bool) : ContinuousOn (orient p d) I := by
  unfold orient
  split_ifs
  · exact hs.cont d.1
  · exact (hs.cont d.1).comp (continuousOn_const.sub continuousOn_id)
      (fun s hs => ⟨by linarith [hs.2], by linarith [hs.1]⟩)

end Chain

end MathlibExt.Rado
