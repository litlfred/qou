/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.BaryPos

/-!
# A face of a triangulation with its corners removed: `punctured_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `punctured_eq`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- A closed face minus its corners. -/
def punctured (s : Finset V) : Set (V → ℝ) := simplex s \ (vertexVec '' (s : Set V))

theorem punctured_eq (s : Finset V) :
    punctured s = simplex s ∩ (vertexVec '' (s : Set V))ᶜ := rfl

end MathlibExt.Rado
