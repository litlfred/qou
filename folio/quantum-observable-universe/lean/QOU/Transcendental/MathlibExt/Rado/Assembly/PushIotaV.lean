/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.VertexVecApply

/-!
# From a cell structure to a triangulation: `push_ιV`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `push_ιV`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem push_ιV (f : C.F) (y : Option (Fin (C.m f)) → ℝ) (o : Option (Fin (C.m f))) :
    C.push f y (C.ιV f o) = y o := by
  unfold push
  rw [Finset.sum_eq_single o]
  · simp [vertexVec_apply]
  · intro o' _ ho'
    rw [vertexVec_apply, if_neg fun h => ho' (C.ιV_injective f h).symm, mul_zero]
  · simp

end CellStructure

end MathlibExt.Rado
