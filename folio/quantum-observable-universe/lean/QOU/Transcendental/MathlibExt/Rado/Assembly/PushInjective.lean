/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushNotMem

/-!
# From a cell structure to a triangulation: `push_injective`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `push_injective`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem push_injective (f : C.F) : Function.Injective (C.push f) := fun y y' h =>
  funext fun o => by rw [← C.push_ιV f y o, ← C.push_ιV f y' o, h]

end CellStructure

end MathlibExt.Rado
