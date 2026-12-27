import QOU.Transcendental.MathlibExt.KhesinClosed.Traces.MissesComp

/-!
# Almost all pairs of closed orbits do not meet: `Misses.avoid`

One step towards `ae_apart_crv`; see `Traces.lean`.

Archimedean step: T2 Misses.avoid
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}

/-- Almost no curve of the family meets another point. -/
lemma Misses.avoid {m m' : M} {c : M → ℝ → M} (h : Misses I ν m c) (hm : m' ≠ m) :
    ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1, c x t ≠ m' := by
  filter_upwards [h (fun _ => m') (piecewiseC1_const m') fun _ _ => hm] with x hx t ht
  exact hx t ht 0 ⟨le_rfl, zero_le_one⟩

end

end MathlibExt.KhesinClosed
