/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsPathRightMem

/-!
# Paths and cycles of arcs in the plane: `IsPath.ne`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.ne`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem IsPath.ne {ds : List (E × Bool)} {a b : Plane} (h : IsPath p ds a b) : a ≠ b :=
  (h.arc hs).ne

end Chain

end MathlibExt.Rado
