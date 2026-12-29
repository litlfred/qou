/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushEqOfPhiMapEq

/-!
# From a cell structure to a triangulation: `mem_K`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `mem_K`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- The triangles: the fan triangles of every cell, carried to the common vertex set. -/
noncomputable def K : Finset (Finset C.V) :=
  Finset.univ.biUnion fun f => (Fan.faces (C.m f) (Nat.zero_lt_of_lt (C.three_le f))).image fun t => t.image (C.ιV f)

theorem mem_K {s : Finset C.V} :
    s ∈ C.K ↔ ∃ f, ∃ t ∈ Fan.faces (C.m f) (Nat.zero_lt_of_lt (C.three_le f)), t.image (C.ιV f) = s := by
  simp [K]

end CellStructure

end MathlibExt.Rado
