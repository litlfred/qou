import QOU.Transcendental.MathlibExt.KhesinClosed.MeanHelicity.ContinuousFormField

/-!
# The mean linking number of the unit loops is the helicity: `lint_cellBdry`

One step towards `mean_eq_helicity`; see `MeanHelicity.lean`.

Archimedean step: T2 lint_cellBdry
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
variable [SimplyConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {α : OneForm I M}

omit [CompactSpace M] [SimplyConnectedSpace M] [MeasurableSpace M] [BorelSpace M] in
/-- The integral along the boundary of a cell. -/
lemma lint_cellBdry (h : IsFieldOn I μ ξ) (hα : IsPotential μ ξ α) {e₁ e₂ e₃ e₄ : ℝ → M}
    (hc : CellEnds e₁ e₂ e₃ e₄) (h₁ : PiecewiseC1 I e₁ 1) (h₂ : PiecewiseC1 I e₂ 1)
    (h₃ : PiecewiseC1 I e₃ 1) (h₄ : PiecewiseC1 I e₄ 1) :
    lint α (bdry e₁ e₂ e₃ e₄) = lint α e₁ + lint α e₂ - lint α e₃ - lint α e₄ := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  have hj := fun {e e' : ℝ → M} => lint_jn (e := e) (e' := e') h.interior h.volume h.smooth hα
  rw [bdry, hj (piecewiseC1_jn h₁ h₂ hc.h₁) (piecewiseC1_jn (piecewiseC1_rev h₃)
    (piecewiseC1_rev h₄) j1) j2, hj h₁ h₂ hc.h₁, hj (piecewiseC1_rev h₃) (piecewiseC1_rev h₄) j1,
    lint_rev, lint_rev]
  ring

end

end MathlibExt.KhesinClosed
