/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsCycleRotate

/-!
# Paths and cycles of arcs in the plane: `pset_rotate`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `pset_rotate`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem pset_rotate (ds : List (E × Bool)) (n : ℕ) : pset p (ds.rotate n) = pset p ds := by
  ext z; simp [mem_pset, List.mem_rotate]

end Chain

end MathlibExt.Rado
