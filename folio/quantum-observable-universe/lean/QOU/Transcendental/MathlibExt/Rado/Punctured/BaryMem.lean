/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.EqVertexVecOfOneLe

/-!
# A face of a triangulation with its corners removed: `bary_mem`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `bary_mem`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- The barycentre of a face. -/
noncomputable def bary (s : Finset V) : V → ℝ := s.centerMass (fun _ => (1 : ℝ)) vertexVec

theorem bary_mem (s : Finset V) (hs : s.Nonempty) : bary s ∈ simplex s :=
  Finset.centerMass_mem_convexHull _ (fun _ _ => zero_le_one)
    (by simpa using hs) (fun v hv => ⟨v, hv, rfl⟩)

end MathlibExt.Rado
