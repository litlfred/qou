/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.FiniteTriangulationPuncturedSubsetRealization

/-!
# A face of a triangulation with its corners removed: `FiniteTriangulation.punctured_subset_realization_of_subset`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `FiniteTriangulation.punctured_subset_realization_of_subset`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- A cell `s` of a face `t` (here an edge) lies, minus its corners, in the realization. -/
theorem FiniteTriangulation.punctured_subset_realization_of_subset {X : Type*}
    [TopologicalSpace X] (T : FiniteTriangulation X) {s t : Finset T.V} (ht : t ∈ T.faces)
    (hst : s ⊆ t) : punctured s ⊆ realization T.faces :=
  fun _ hx => Set.mem_biUnion ht (convexHull_mono (Set.image_mono (by exact_mod_cast hst)) hx.1)

end MathlibExt.Rado
