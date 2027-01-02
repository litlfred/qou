/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.SrcNeTgt

/-!
# Paths and cycles of arcs in the plane: `IsPath.ne_nil`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsPath.ne_nil`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem IsPath.ne_nil : ∀ {ds : List (E × Bool)} {a b : Plane}, IsPath p ds a b → ds ≠ []
  | [], _, _, h => h.elim
  | _ :: _, _, _, _ => List.cons_ne_nil _ _

end Chain

end MathlibExt.Rado
