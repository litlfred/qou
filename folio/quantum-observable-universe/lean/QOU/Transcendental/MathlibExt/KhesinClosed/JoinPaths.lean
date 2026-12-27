import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.MovesJoin

/-!
# Paths that move every small set into one place

Two families of paths that are spread out can be joined (`Moves.join`). So on a connected manifold
without boundary points every point has a neighbourhood that moves, along paths that are spread out,
into a given open set (`exists_moves`).

Archimedean step: T2 exists_moves chain of translations in charts
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [MeasurableSpace M] [BorelSpace M] {ν : Measure M}
variable [IsManifold I ∞ M] [T2Space M] {μ : ThreeForm I M}

/-- **Every small set moves into a given open set.** -/
theorem exists_moves [PreconnectedSpace M] (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
    (hint : ∀ x : M, extChartAt I x x ∈ interior (range I)) {W : Set M} (hW : IsOpen W)
    (hne : W.Nonempty) (x : M) : ∃ V : Set M, IsOpen V ∧ x ∈ V ∧ ∃ ρ, Moves I ν V W ρ := by
  let S : Set M := {x | ∃ V : Set M, IsOpen V ∧ x ∈ V ∧ ∃ ρ, Moves I ν V W ρ}
  -- every point has a neighbourhood on which membership in `S` spreads
  have key : ∀ x₀ : M, ∃ N ∈ 𝓝 x₀, ∀ a ∈ N, ∀ b ∈ N, b ∈ S → a ∈ S := by
    intro x₀
    obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (target_mem_nhds (hint x₀))
    refine ⟨(extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' Metric.ball (extChartAt I x₀ x₀) r,
      inter_mem (extChartAt_source_mem_nhds x₀)
        ((continuousAt_extChartAt x₀).preimage_mem_nhds (Metric.ball_mem_nhds _ hr)),
      fun a ha b hb' hbS => ?_⟩
    obtain ⟨V₂, hV₂, hbV, ρ, hρ⟩ := hbS
    obtain ⟨V, hV, haV, τ, hτ⟩ := exists_translation hint hμ hν hb ha.1 hb'.1 ha.2 hb'.2
      (hV₂.mem_nhds hbV)
    exact ⟨V, hV, haV, _, hτ.join hV₂ hρ⟩
  have ho : IsOpen S := isOpen_iff_mem_nhds.2 fun x hx => by
    obtain ⟨N, hN, h⟩ := key x
    exact mem_of_superset hN fun a ha => h a ha x (mem_of_mem_nhds hN) hx
  have hc : IsClosed S := isOpen_compl_iff.1 <| isOpen_iff_mem_nhds.2 fun x hx => by
    obtain ⟨N, hN, h⟩ := key x
    exact mem_of_superset hN fun a ha haS => hx (h x (mem_of_mem_nhds hN) a ha haS)
  have hSne : S.Nonempty := by
    obtain ⟨w, hw⟩ := hne
    obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (target_mem_nhds (hint w))
    exact ⟨w, exists_translation hint hμ hν hb (mem_extChartAt_source w) (mem_extChartAt_source w)
      (Metric.mem_ball_self hr) (Metric.mem_ball_self hr) (hW.mem_nhds hw)⟩
  have := IsClopen.eq_univ ⟨hc, ho⟩ hSne
  exact (this ▸ mem_univ x : x ∈ S)

end

end MathlibExt.KhesinClosed
