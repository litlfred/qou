import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean.MeasurableSetInCBall

/-!
# The mean of the absolute Gauss integral of a curve and a random segment: `lintegral_near`

One step towards `rung_left`; see `RungMean.lean`.

Archimedean step: T2 lintegral_near
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

omit [T2Space M] in
/-- A curve in the chart, as a measurable function. -/
lemma lintegral_near {k : OpenPartialHomeomorph M R3} {r : ℝ} {a : ℝ → M}
    (hm : MeasurableSet (Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r)) (F : ℝ → M → ℝ≥0∞) :
    ∫⁻ s in Icc (0 : ℝ) 1, (chartCBall k r).indicator (F s) (a s) =
      ∫⁻ s in Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r, F s (a s) := by
  have h1 : ∀ s, (chartCBall k r).indicator (F s) (a s) =
      (a ⁻¹' chartCBall k r).indicator (fun s => F s (a s)) s := fun s => rfl
  simp_rw [h1]
  have h2 : ∫⁻ s in Icc (0 : ℝ) 1, (a ⁻¹' chartCBall k r).indicator (fun s => F s (a s)) s =
      ∫⁻ s in Icc (0 : ℝ) 1,
        (Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r).indicator (fun s => F s (a s)) s :=
    setLIntegral_congr_fun measurableSet_Icc fun s hs => by
      by_cases h : s ∈ a ⁻¹' chartCBall k r
      · rw [indicator_of_mem h]
        exact (indicator_of_mem (s := Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r) ⟨hs, h⟩
          fun s => F s (a s)).symm
      · rw [indicator_of_notMem h, indicator_of_notMem fun h' => h h'.2]
  rw [h2, lintegral_indicator hm, Measure.restrict_restrict hm,
    inter_eq_left.2 inter_subset_left]

end

end MathlibExt.KhesinClosed
