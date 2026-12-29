/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.IsPreconnectedComplE

/-!
# Chart discs on a surface modelled on `ℂ`

Bean `qou-0nr6`, issue #16026: Radó's theorem for compact Riemann surfaces, step S2.

A *chart disc* is the preimage, under a chart to `ℂ`, of a round disc of radius `ρ` whose
concentric disc of a larger radius `b` still lies in the chart's target. It has an open part
`D`, a closed part `E = D ∪ γ` and a boundary circle `γ`. The extra room up to `b` gives the
annulus that shows the complement of `E` is connected when the surface is
(`ChartDisc.isPreconnected_compl_closed`). That fact drives `ChartDisc.not_circle_subset`:
in a cover with enough room, no boundary circle lies inside another closed disc.

No axiom, no `sorry`.

The earlier results, one per module, are in `ChartDisc/`.

Archimedean step: T3 `not_γ_subset_E`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

/-- **No circle inside another closed disc.** If the open disc `d'.D` has a point outside the
closed disc `d.E`, and some point lies outside both closed discs, then the circle of `d'` is not
contained in `d.E`. -/
theorem not_γ_subset_E [T2Space X] [PreconnectedSpace X] (d' : ChartDisc X) {p q : X}
    (hp : p ∈ d'.D) (hpE : p ∉ d.E) (hq : q ∉ d'.E) (hqE : q ∉ d.E) : ¬ d'.γ ⊆ d.E := by
  intro hγ
  have hsub : d.Eᶜ ⊆ d'.D ∪ d'.Eᶜ := by
    intro y hy
    by_cases hyD : y ∈ d'.D
    · exact Or.inl hyD
    · refine Or.inr fun hyE' => ?_
      rw [E_eq_D_union_γ] at hyE'
      rcases hyE' with h | h
      · exact hyD h
      · exact hy (hγ h)
  rcases d.isPreconnected_compl_E.subset_or_subset d'.isOpen_D d'.isClosed_E.isOpen_compl
    (disjoint_compl_right.mono_left d'.D_subset_E) hsub with h | h
  · exact hq (d'.D_subset_E (h hqE))
  · exact h hpE (d'.D_subset_E hp)

end ChartDisc

end MathlibExt.Rado
