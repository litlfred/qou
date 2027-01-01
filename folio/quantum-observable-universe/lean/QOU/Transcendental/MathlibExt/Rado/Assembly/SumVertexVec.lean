/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.VertexVecNonneg

/-!
# From a cell structure to a triangulation: `sum_vertexVec`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `sum_vertexVec`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem sum_vertexVec {α : Type*} [Fintype α] [DecidableEq α] (a : α) :
    ∑ b, vertexVec a b = 1 := by
  simp [vertexVec_apply]

end CellStructure

end MathlibExt.Rado
