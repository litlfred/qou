import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.ScatterJn

/-!
# Random curves that are spread out over the manifold: `Scatter.rev`

One step towards `Scatter.mean_dbl`; see `RandomLoops.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z Z' : Type*} [MeasurableSpace Z] [MeasurableSpace Z'] {P : Measure Z} {P' : Measure Z'}
  {ν : Measure M} {S S' : Type*}
variable {a b : S → Z → ℝ → M}

/-- **Reversing the curves.** -/
theorem Scatter.rev (ha : Scatter I P ν a) : Scatter I P ν fun p z => rev 1 (a p z) := by
  have hr : ∀ t ∈ Icc (0 : ℝ) 1, 1 - t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.2], by linarith [ht.1]⟩
  refine ⟨fun p z => piecewiseC1_rev (ha.smooth p z), fun p t ht => ha.meas p _ (hr t ht),
    ?_, fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · obtain ⟨C, hC, h1⟩ := ha.spread
    exact ⟨C, hC, fun p t ht => h1 p _ (hr t ht)⟩
  · obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    exact ⟨C, hC, fun p z => speed_rev hℓ (ha.smooth p z) (h1 p z)⟩
  · obtain ⟨δ, hδ, h1⟩ := ha.equi ε hε
    refine ⟨δ, hδ, fun p z s hs t ht hd => h1 p z _ (hr s hs) _ (hr t ht) ?_⟩
    rw [Real.dist_eq] at hd ⊢
    rw [abs_sub_comm] at hd
    convert hd using 2; ring

end

end MathlibExt.KhesinClosed
