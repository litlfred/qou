import QOU.Transcendental.MathlibExt.KhesinClosed.LinkPolygon.AbsGaussCongrRight

/-!
# Linking numbers with random polygons: `Loops.piece_speed`

One step towards `pol_link`; see `LinkPolygon.lean`.

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The speeds of the pieces of the loops in the charts of a net. -/
lemma Loops.piece_speed [CompactSpace M] {𝒜 : Set (ℝ → M)} (h : Loops I 𝒜) {K : ℕ} (hK : 0 < K)
    {d δ ε : ℝ} {x : Fin K → M} {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ}
    (N : Net I hK d δ ε x l κ ρ ρ') : ∃ A : Fin K → ℝ, (∀ j, 0 ≤ A j) ∧ ∀ a ∈ 𝒜, NearNet d δ x a →
      ∀ j : Fin K, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
        nrm (deriv (fun t => l j (piece a (grid K j) (grid K (j + 1)) t)) t) ≤ A j := by
  choose A hA h1 using fun j => h.speed _ (isGauge_chart (N.hl j) (ρ j))
  refine ⟨A, hA, fun a ha hn j => ?_⟩
  have h2 := speed_piece (isGauge_chart (N.hl j) (ρ j)) (h.loop a ha).piecewise (hA j) (h1 j a ha)
    (grid_mem j).1 (grid_lt hK j.2) (grid_mem (j + 1)).2
  filter_upwards [chart_speed (N.hl j) (piecewiseC1_piece (h.loop a ha).piecewise (grid_mem j).1
    (grid_lt hK j.2) (grid_mem (j + 1)).2) h2] with t h3 ht
  have h4 := N.lb j (hn.step j t ht)
  exact h3 ht h4.1 h4.2

end

end MathlibExt.KhesinClosed
