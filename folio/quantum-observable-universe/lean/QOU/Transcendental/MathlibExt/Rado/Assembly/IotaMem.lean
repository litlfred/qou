/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.IotaInjective

/-!
# From a cell structure to a triangulation: `ι_mem`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `ι_mem`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-! ### The vertex set and the pushforward of fan coordinates -/

/-- All cone vertices. -/
noncomputable def verts : Finset X := Finset.univ.biUnion fun f => Finset.univ.image (C.ι f)

/-- The vertex type of the triangulation. -/
abbrev V : Type := ↥C.verts

theorem ι_mem (f : C.F) (o : Option (Fin (C.m f))) : C.ι f o ∈ C.verts :=
  Finset.mem_biUnion.2 ⟨f, Finset.mem_univ _, Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩

end CellStructure

end MathlibExt.Rado
