/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.StarConvexPunctured

/-!
# A face of a triangulation with its corners removed: `FiniteTriangulation.punctured_subset_realization`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `FiniteTriangulation.punctured_subset_realization`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

theorem FiniteTriangulation.punctured_subset_realization {X : Type*} [TopologicalSpace X]
    (T : FiniteTriangulation X) {t : Finset T.V} (ht : t ∈ T.faces) :
    punctured t ⊆ realization T.faces :=
  fun _ hx => Set.mem_biUnion ht hx.1

end MathlibExt.Rado
