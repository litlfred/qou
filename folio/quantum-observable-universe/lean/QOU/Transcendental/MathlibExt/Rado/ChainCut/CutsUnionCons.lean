/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainCut.CutsUnionNil

/-!
# Cutting a cycle of arcs along paths of arcs: `cutsUnion_cons`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainCut`.

Archimedean step: T3 `cutsUnion_cons`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

theorem cutsUnion_cons (P : List (E × Bool)) (L : List (List (E × Bool))) :
    cutsUnion p (P :: L) = cutsUnion p L ∪ pset p P := by
  ext z; simp [cutsUnion, or_comm]

end Chain

end MathlibExt.Rado
