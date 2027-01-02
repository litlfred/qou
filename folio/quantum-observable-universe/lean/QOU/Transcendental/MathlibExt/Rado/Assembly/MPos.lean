/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushEqOfPhiMapEq

/-!
# From a cell structure to a triangulation: `m_pos`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `m_pos`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-! ### The triangulation -/

theorem m_pos (f : C.F) : 0 < C.m f := by have := C.three_le f; omega

end CellStructure

end MathlibExt.Rado
