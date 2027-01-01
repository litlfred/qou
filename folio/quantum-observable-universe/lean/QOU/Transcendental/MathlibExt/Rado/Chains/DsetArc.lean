/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathSrcHead
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `dset_arc`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `dset_arc`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem dset_arc (d : E × Bool) : IsArcBetween (dset p d) (src p d) (tgt p d) := by
  obtain ⟨e, b⟩ := d
  have h : IsArcBetween (p e '' I) (p e 0) (p e 1) := ⟨p e, hs.cont e, hs.inj e, rfl, rfl, rfl⟩
  cases b
  · exact h.reverse
  · exact h

end Chain

end MathlibExt.Rado
