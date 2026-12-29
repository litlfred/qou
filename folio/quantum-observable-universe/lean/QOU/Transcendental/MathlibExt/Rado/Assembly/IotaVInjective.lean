/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.IotaMem

/-!
# From a cell structure to a triangulation: `ιV_injective`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `ιV_injective`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- The cone vertex as a vertex of the triangulation. -/
noncomputable def ιV (f : C.F) (o : Option (Fin (C.m f))) : C.V := ⟨C.ι f o, C.ι_mem f o⟩

theorem ιV_injective (f : C.F) : Function.Injective (C.ιV f) := fun o o' h =>
  C.ι_injective f (congrArg Subtype.val h)

end CellStructure

end MathlibExt.Rado
