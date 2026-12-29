/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.SkZeroEnd
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiZeroNeOne

/-!
# From a cell structure to a triangulation: `sk_one_end`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `sk_one_end`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem sk_one_end (σ : C.S) (t : ℝ) : C.sk σ t (C.π σ 1) = t := by
  simp [sk, (C.π_zero_ne_one σ).symm]

end CellStructure

end MathlibExt.Rado
