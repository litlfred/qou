import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLegs.FamScatter

/-!
# The unit loops through a random point: `equi_cseg`

One step towards `scatter_end`; see `RandomLegs.lean`.

Archimedean step: T2 a homothety multiplies volumes by a constant
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {S : Type*}
variable [IsManifold I ∞ M] [CompactSpace M] [BorelSpace M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}

omit [CompactSpace M] [MeasurableSpace M] [IsManifold I ∞ M] [BorelSpace M] in
/-- Segments of a ball of a chart are uniformly continuous with one modulus. -/
lemma equi_cseg (hk : SmoothChart I k) (R : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, ∀ p q : R3,
    nrm p ≤ R → nrm q ≤ R → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
      dist (cseg k p q s) (cseg k p q t) < ε := by
  have hc : Continuous fun z : (R3 × R3) × ℝ => cseg k z.1.1 z.1.2 z.2 := by
    unfold cseg
    exact hk.smooth_symm.continuous.comp (by fun_prop)
  have h1 := (((isCompact_nrm_le R).prod (isCompact_nrm_le R)).prod
    (isCompact_Icc (a := (0 : ℝ)) (b := 1))).uniformContinuousOn_of_continuous hc.continuousOn
  obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 h1 ε hε
  refine ⟨δ, hδ, fun p q hp hq s hs t ht hd =>
    h2 ((p, q), s) ⟨⟨hp, hq⟩, hs⟩ ((p, q), t) ⟨⟨hp, hq⟩, ht⟩ ?_⟩
  rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg]
  exact hd

end

end MathlibExt.KhesinClosed
