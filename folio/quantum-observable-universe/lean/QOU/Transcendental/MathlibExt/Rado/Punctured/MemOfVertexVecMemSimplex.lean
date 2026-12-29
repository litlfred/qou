/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.SimplexSubsetCoords

/-!
# A face of a triangulation with its corners removed: `mem_of_vertexVec_mem_simplex`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `mem_of_vertexVec_mem_simplex`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

theorem mem_of_vertexVec_mem_simplex {s : Finset V} {v : V} (h : vertexVec v ∈ simplex s) :
    v ∈ s := by
  by_contra hv
  have := (simplex_subset_coords s h).2 v hv
  simp [vertexVec] at this

end MathlibExt.Rado
