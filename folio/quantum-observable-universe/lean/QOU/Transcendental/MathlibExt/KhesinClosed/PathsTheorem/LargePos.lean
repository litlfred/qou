import QOU.Transcendental.MathlibExt.KhesinClosed.PathsTheorem.OrbitLinkingIff

/-!
# Khesin's Theorem 2.5 for suitable paths: `large_pos`

One step towards `khesin_paths`; see `PathsTheorem.lean`.

Archimedean step: T3 large_pos
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {ξ : Field I M} {g : ℝ → M → M}

lemma large_pos : ∀ᶠ T : ℝ × ℝ in large, 0 < T.1 ∧ 0 < T.2 := by
  have : ∀ᶠ T : ℝ × ℝ in atTop ×ˢ atTop, 0 < T.1 ∧ 0 < T.2 :=
    (eventually_gt_atTop 0).prod_mk (eventually_gt_atTop 0)
  exact this.filter_mono inf_le_left

end

end

end MathlibExt.KhesinClosed
