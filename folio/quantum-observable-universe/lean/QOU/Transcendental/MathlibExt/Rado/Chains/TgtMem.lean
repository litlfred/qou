/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.SrcMem
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `tgt_mem`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `tgt_mem`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem tgt_mem (d : E × Bool) : tgt p d ∈ dset p d := (dset_arc hs d).right_mem

end Chain

end MathlibExt.Rado
