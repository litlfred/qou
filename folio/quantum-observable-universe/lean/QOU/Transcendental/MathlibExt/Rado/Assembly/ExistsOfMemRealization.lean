/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushMemRealization

/-!
# From a cell structure to a triangulation: `exists_of_mem_realization`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `exists_of_mem_realization`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem exists_of_mem_realization {x : C.V → ℝ} (hx : x ∈ realization C.K) :
    ∃ f z, ‖z‖ ≤ 1 ∧ C.push f (Fan.ψ (C.m f) z) = x := by
  simp only [realization, mem_iUnion] at hx
  obtain ⟨s, hs, hxs⟩ := hx
  obtain ⟨f, t, ht, rfl⟩ := C.mem_K.1 hs
  have hp := C.pull_mem_simplex f hxs
  obtain ⟨z, hz, hzx⟩ := Fan.ψ_surj (C.three_le f)
    (show C.pull f x ∈ realization (Fan.faces (C.m f) _) from
      mem_iUnion₂.2 ⟨t, ht, hp⟩)
  exact ⟨f, z, hz, by rw [hzx, C.push_pull f hxs]⟩

end CellStructure

end MathlibExt.Rado
