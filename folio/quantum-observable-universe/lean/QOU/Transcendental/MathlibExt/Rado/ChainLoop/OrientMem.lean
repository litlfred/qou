/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.ContinuousOnOrient

/-!
# The boundary loop of a cycle of arcs: `orient_mem`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `orient_mem`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

omit hs in
theorem orient_mem (d : E × Bool) {s : ℝ} (h : s ∈ I) : orient p d s ∈ dset p d := by
  unfold orient
  split_ifs
  · exact mem_image_of_mem _ h
  · exact mem_image_of_mem _ ⟨by linarith [h.2], by linarith [h.1]⟩

end Chain

end MathlibExt.Rado
