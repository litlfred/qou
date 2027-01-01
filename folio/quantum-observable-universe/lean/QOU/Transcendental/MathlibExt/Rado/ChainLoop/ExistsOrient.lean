/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.OrientInjOn

/-!
# The boundary loop of a cycle of arcs: `exists_orient`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `exists_orient`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

omit hs in
theorem exists_orient (d : E × Bool) {z : Plane} (hz : z ∈ dset p d) :
    ∃ s ∈ I, orient p d s = z := by
  obtain ⟨u, hu, rfl⟩ := hz
  unfold orient
  by_cases h : d.2
  · exact ⟨u, hu, by simp [h]⟩
  · exact ⟨1 - u, ⟨by linarith [hu.2], by linarith [hu.1]⟩, by simp [h]⟩

end Chain

end MathlibExt.Rado
