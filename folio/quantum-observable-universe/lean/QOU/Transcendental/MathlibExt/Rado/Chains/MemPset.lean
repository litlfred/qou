/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetAppend

/-!
# Paths and cycles of arcs in the plane: `mem_pset`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `mem_pset`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

theorem mem_pset {ds : List (E × Bool)} {z : Plane} :
    z ∈ pset p ds ↔ ∃ d ∈ ds, z ∈ dset p d := by
  induction ds with
  | nil => simp
  | cons d r ih => simp [ih]

end Chain

end MathlibExt.Rado
