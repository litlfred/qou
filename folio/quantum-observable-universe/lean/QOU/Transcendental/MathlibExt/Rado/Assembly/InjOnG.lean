/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.ContinuousOnG

/-!
# From a cell structure to a triangulation: `injOn_G`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `injOn_G`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

variable [Nonempty X]

theorem injOn_G : InjOn C.G (realization C.K) := by
  intro x hx x' hx' h
  obtain ⟨f, z, hz, rfl⟩ := C.exists_of_mem_realization hx
  obtain ⟨g, w, hw, rfl⟩ := C.exists_of_mem_realization hx'
  rw [C.G_push f hz, C.G_push g hw] at h
  exact C.push_eq_of_Φ_eq hz hw h

end CellStructure

end MathlibExt.Rado
