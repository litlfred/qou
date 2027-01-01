/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.MemK

/-!
# From a cell structure to a triangulation: `push_mem_realization`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `push_mem_realization`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem push_mem_realization (f : C.F) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    C.push f (Fan.ψ (C.m f) z) ∈ realization C.K := by
  have h := Fan.ψ_mapsTo (C.three_le f) hz
  simp only [realization, mem_iUnion] at h ⊢
  obtain ⟨t, ht, hzt⟩ := h
  exact ⟨_, C.mem_K.2 ⟨f, t, ht, rfl⟩, C.push_mem_simplex f hzt⟩

end CellStructure

end MathlibExt.Rado
