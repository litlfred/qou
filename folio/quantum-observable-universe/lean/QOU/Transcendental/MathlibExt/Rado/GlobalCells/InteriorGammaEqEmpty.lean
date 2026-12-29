/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.GlobalCells.ThreeLeLength

/-!
# The cell structure of a good cover: `interior_γ_eq_empty`

One step of `QOU.Transcendental.MathlibExt.Rado.GlobalCells`.

Archimedean step: T3 `interior_γ_eq_empty`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

variable [T2Space X]

include hfin in
theorem interior_γ_eq_empty (i : ι) : interior (d i).γ = ∅ := by
  by_contra hne
  obtain ⟨x, hx⟩ := nonempty_iff_ne_empty.2 hne
  have hsub : interior (d i).γ ⊆ (d i).φ.source :=
    interior_subset.trans ((d i).γ_subset_E.trans (E_subset_source d i))
  have hopen := (d i).φ.isOpen_image_of_subset_source isOpen_interior hsub
  have hsph : (d i).φ '' interior (d i).γ ⊆ sphere (d i).c (d i).ρ := by
    rintro _ ⟨y, hy, rfl⟩
    exact φ_mem_sphere d (interior_subset hy)
  have := interior_maximal hsph hopen
  rw [interior_sphere _ (d i).ρ_pos.ne'] at this
  exact this ⟨x, hx, rfl⟩

end Segs

end MathlibExt.Rado
