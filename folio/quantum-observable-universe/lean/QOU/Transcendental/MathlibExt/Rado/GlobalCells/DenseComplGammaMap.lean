/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.GlobalCells.InteriorGammaEqEmpty

/-!
# The cell structure of a good cover: `dense_compl_Γ`

One step of `QOU.Transcendental.MathlibExt.Rado.GlobalCells`.

Archimedean step: T3 `dense_compl_Γ`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

variable [T2Space X]

include hfin in
theorem dense_compl_Γ : Dense (Γ d)ᶜ := by
  haveI := Fintype.ofFinite ι
  have h : ∀ s : Finset ι, Dense (⋂ i ∈ s, (d i).γᶜ) := by
    intro s
    induction s using Finset.cons_induction with
    | empty => simp
    | cons a s _ ih =>
      simp only [Finset.mem_cons, iInter_iInter_eq_or_left]
      exact (interior_eq_empty_iff_dense_compl.1 (interior_γ_eq_empty d hfin a)).inter_of_isOpen_left
        ih (d a).isCompact_γ.isClosed.isOpen_compl
  have := h Finset.univ
  simp only [Finset.mem_univ, iInter_true] at this
  rwa [Γ, compl_iUnion]

end Segs

end MathlibExt.Rado
