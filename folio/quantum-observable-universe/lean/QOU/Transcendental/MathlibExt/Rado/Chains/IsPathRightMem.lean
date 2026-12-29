/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathLeftMem

/-!
# Paths and cycles of arcs in the plane: `IsPath.right_mem`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.right_mem`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem IsPath.right_mem {ds : List (E × Bool)} {a b : Plane} (h : IsPath p ds a b) :
    b ∈ pset p ds := (h.arc hs).right_mem

end Chain

end MathlibExt.Rado
