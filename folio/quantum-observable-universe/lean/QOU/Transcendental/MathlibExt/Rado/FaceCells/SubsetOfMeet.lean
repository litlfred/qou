/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartCells

/-!
# A chart cell, back on the surface: `subset_of_meet`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `subset_of_meet`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

/-- Two connected open sets missing a closed set `Γ`, whose closures add only points of `Γ`,
coincide as soon as they meet. -/
theorem subset_of_meet {X : Type*} [TopologicalSpace X] {U V Γ : Set X} (hU : IsPreconnected U)
    (hUΓ : Disjoint U Γ) (hV : IsOpen V) (hVc : closure V ⊆ V ∪ Γ) (hm : (U ∩ V).Nonempty) :
    U ⊆ V := by
  refine hU.subset_left_of_subset_union hV isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_right (compl_subset_compl.2 subset_closure)) (fun x hx => ?_) hm
  by_cases h : x ∈ closure V
  · rcases hVc h with h' | h'
    · exact Or.inl h'
    · exact absurd h' (hUΓ.ne_of_mem hx · rfl)
  · exact Or.inr h

end MathlibExt.Rado
