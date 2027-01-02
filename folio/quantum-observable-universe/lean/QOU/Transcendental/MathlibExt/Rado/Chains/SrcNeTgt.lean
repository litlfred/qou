/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.MeetD
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `src_ne_tgt`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `src_ne_tgt`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem src_ne_tgt (d : E × Bool) : src p d ≠ tgt p d := (dset_arc hs d).ne

end Chain

end MathlibExt.Rado
