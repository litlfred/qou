/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.InjOnG

/-!
# From a cell structure to a triangulation: `surjOn_G`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `surjOn_G`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

variable [Nonempty X]

theorem surjOn_G : SurjOn C.G (realization C.K) univ := by
  intro y _
  obtain ⟨f, z, hz, rfl⟩ := C.cover y
  exact ⟨_, C.push_mem_realization f hz, C.G_push f hz⟩

end CellStructure

end MathlibExt.Rado
