/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.SurjOnG

/-!
# From a cell structure to a triangulation: `card_K`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `card_K`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

variable [Nonempty X]

theorem card_K {s : Finset C.V} (hs : s ∈ C.K) : s.card = 3 := by
  obtain ⟨f, t, ht, rfl⟩ := C.mem_K.1 hs
  rw [Finset.card_image_of_injective _ (C.ιV_injective f)]
  exact (Fan.discTriangulation (C.three_le f)).card_face t ht

end CellStructure

end MathlibExt.Rado
