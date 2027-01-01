/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushIotaV

/-!
# From a cell structure to a triangulation: `push_notMem`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `push_notMem`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem push_notMem (f : C.F) (y : Option (Fin (C.m f)) → ℝ) (v : C.V)
    (hv : ∀ o, C.ιV f o ≠ v) : C.push f y v = 0 := by
  unfold push
  refine Finset.sum_eq_zero fun o _ => ?_
  rw [vertexVec_apply, if_neg (Ne.symm (hv o)), mul_zero]

end CellStructure

end MathlibExt.Rado
