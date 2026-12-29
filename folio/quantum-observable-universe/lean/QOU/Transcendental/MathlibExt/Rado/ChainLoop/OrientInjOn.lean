/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.OrientMem

/-!
# The boundary loop of a cycle of arcs: `orient_injOn`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `orient_injOn`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem orient_injOn (d : E × Bool) : InjOn (orient p d) I := by
  intro s hs' t ht h
  unfold orient at h
  split_ifs at h
  · exact hs.inj d.1 hs' ht h
  · have := hs.inj d.1 ⟨by linarith [hs'.2], by linarith [hs'.1]⟩
      ⟨by linarith [ht.2], by linarith [ht.1]⟩ h
    linarith

end Chain

end MathlibExt.Rado
