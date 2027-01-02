/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushMemSimplex

/-!
# From a cell structure to a triangulation: `pull_mem_simplex`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `pull_mem_simplex`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- Coordinates on all vertices, read back on the cone vertices of `f`. -/
noncomputable def pull (f : C.F) (x : C.V → ℝ) : Option (Fin (C.m f)) → ℝ := fun o => x (C.ιV f o)

theorem pull_mem_simplex (f : C.F) {t : Finset (Option (Fin (C.m f)))} {x : C.V → ℝ}
    (hx : x ∈ simplex (t.image (C.ιV f))) : C.pull f x ∈ simplex t := by
  rw [mem_simplex_iff] at hx ⊢
  obtain ⟨hnn, hout, hsum⟩ := hx
  refine ⟨fun o => hnn _, fun o ho => hout _ fun h => ?_, ?_⟩
  · obtain ⟨o', ho', he⟩ := Finset.mem_image.1 h
    exact ho (C.ιV_injective f he ▸ ho')
  · unfold pull
    rw [← Finset.sum_subset (Finset.subset_univ t) fun o _ ho => hout _ fun h => by
      obtain ⟨o', ho', he⟩ := Finset.mem_image.1 h
      exact ho (C.ιV_injective f he ▸ ho'),
      ← Finset.sum_image fun a _ b _ h => C.ιV_injective f h,
      Finset.sum_subset (Finset.subset_univ _) fun v _ hv => hout v hv]
    exact hsum

end CellStructure

end MathlibExt.Rado
