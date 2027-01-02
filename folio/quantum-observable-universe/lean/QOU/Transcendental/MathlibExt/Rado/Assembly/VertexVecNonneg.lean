/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.BdPoint

/-!
# From a cell structure to a triangulation: `vertexVec_nonneg`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `vertexVec_nonneg`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-! ### Pushing and pulling simplices -/

theorem vertexVec_nonneg {α : Type*} [DecidableEq α] (a b : α) : 0 ≤ vertexVec a b := by
  rw [vertexVec_apply]; split_ifs <;> norm_num

end CellStructure

end MathlibExt.Rado
