/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetCons

/-!
# Paths and cycles of arcs in the plane: `pset_append`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `pset_append`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

theorem pset_append (ds es : List (E × Bool)) :
    pset p (ds ++ es) = pset p ds ∪ pset p es := by
  induction ds with
  | nil => simp
  | cons d r ih => simp [ih, union_assoc]

end Chain

end MathlibExt.Rado
