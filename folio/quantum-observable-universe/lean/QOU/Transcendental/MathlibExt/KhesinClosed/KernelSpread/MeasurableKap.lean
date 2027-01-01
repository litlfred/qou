import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.MeasurableSetChartCBall

/-!
# The kernel `1/r²` against a spread measure: `measurable_kap`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 measurable_kap
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma measurable_kap (k : OpenPartialHomeomorph M R3) (R : ℝ) :
    Measurable fun p : M × M => kap k R p.1 p.2 := by
  have hS := measurableSet_chartCBall k R
  have h1 : Measurable ((chartCBall k R).indicator k) := by
    refine measurable_of_restrict_of_restrict_compl hS ?_ ?_
    · have h3 : (chartCBall k R).domRestrict ((chartCBall k R).indicator k) =
          (chartCBall k R).domRestrict k := funext fun x => indicator_of_mem x.2 _
      rw [h3]
      exact (k.continuousOn.mono inter_subset_left).domRestrict.measurable
    · have h3 : (chartCBall k R)ᶜ.domRestrict ((chartCBall k R).indicator k) = fun _ => 0 :=
        funext fun x => indicator_of_notMem x.2 _
      rw [h3]
      exact measurable_const
  have h2 : (fun p : M × M => kap k R p.1 p.2) = fun p =>
      (chartCBall k R).indicator (fun _ => (1 : ℝ≥0∞)) p.1 *
        (chartCBall k R).indicator (fun _ => (1 : ℝ≥0∞)) p.2 * ENNReal.ofReal
          (ker ((chartCBall k R).indicator k p.1 - (chartCBall k R).indicator k p.2)) := by
    funext p
    change (chartCBall k R).indicator _ p.1 * (chartCBall k R).indicator _ p.2 * _ = _
    by_cases h3 : p.1 ∈ chartCBall k R
    · by_cases h4 : p.2 ∈ chartCBall k R
      · rw [indicator_of_mem h3 k, indicator_of_mem h4 k]
      · rw [indicator_of_notMem h4, mul_zero, zero_mul, zero_mul]
    · rw [indicator_of_notMem h3]; simp only [zero_mul]
  rw [h2]
  have h3 : Measurable ((chartCBall k R).indicator fun _ => (1 : ℝ≥0∞)) :=
    measurable_const.indicator hS
  exact ((h3.comp measurable_fst).mul (h3.comp measurable_snd)).mul
    (measurable_ker.comp ((h1.comp measurable_fst).sub (h1.comp measurable_snd))).ennreal_ofReal

end

end MathlibExt.KhesinClosed
