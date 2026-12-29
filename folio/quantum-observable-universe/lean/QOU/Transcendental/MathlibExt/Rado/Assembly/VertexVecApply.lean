/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.IotaVInjective

/-!
# From a cell structure to a triangulation: `vertexVec_apply`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `vertexVec_apply`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- Fan coordinates of cell `f`, pushed to coordinates on all vertices. -/
noncomputable def push (f : C.F) (y : Option (Fin (C.m f)) → ℝ) : C.V → ℝ := fun v =>
  ∑ o, y o * vertexVec (C.ιV f o) v

theorem vertexVec_apply {α : Type*} [DecidableEq α] (a b : α) :
    vertexVec a b = if b = a then 1 else 0 := by
  simp [vertexVec, Pi.single_apply]

end CellStructure

end MathlibExt.Rado
