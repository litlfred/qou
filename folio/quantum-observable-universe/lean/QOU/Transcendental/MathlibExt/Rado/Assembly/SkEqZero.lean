/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.SkOfEnd
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiZeroNeOne

/-!
# From a cell structure to a triangulation: `sk_eq_zero`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `sk_eq_zero`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem sk_eq_zero (σ : C.S) (t : ℝ) {x : X} (h0 : x ≠ C.π σ 0) (h1 : x ≠ C.π σ 1) :
    C.sk σ t x = 0 := by simp [sk, h0, h1]

end CellStructure

end MathlibExt.Rado
