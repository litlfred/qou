/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetRev
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `IsPath.src_head`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.src_head`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

theorem IsPath.src_head {x : E × Bool} {r : List (E × Bool)} {a b : Plane}
    (h : IsPath p (x :: r) a b) : src p x = a := by
  cases r with
  | nil => exact h.1
  | cons _ _ => exact h.1

end Chain

end MathlibExt.Rado
