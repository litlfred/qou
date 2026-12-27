import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean.ExistsRungPoint

/-!
# The mean of the absolute Gauss integral of a curve and a random segment: `rungB_int`

One step towards `rung_left`; see `RungMean.lean`.

Archimedean step: T2 rungB_int
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
variable [IsManifold I ∞ M]

omit [T2Space M] in
/-- The bound, from the bound for the density. -/
lemma rungB_int (k : OpenPartialHomeomorph M R3) (r A : ℝ) (a : ℝ → M) (q m : R3) (C : ℝ≥0∞)
    (hC : C ≠ ⊤) : ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, C * (ENNReal.ofReal A +
      (chartCBall k (r + 1)).indicator (fun x =>
        rungU (k x - q) (deriv (fun t => k (a t)) s) (m - q) t) (a s)) =
          C * (ENNReal.ofReal A + rungB k r a q m) := by
  simp_rw [lintegral_const_mul' _ _ hC]
  congr 1
  simp_rw [lintegral_add_left measurable_const]
  simp only [lintegral_const, Measure.restrict_apply_univ, Real.volume_Icc, sub_zero,
    ENNReal.ofReal_one, mul_one]
  congr 1
  refine lintegral_congr fun s => ?_
  by_cases h : a s ∈ chartCBall k (r + 1)
  · simp only [indicator_of_mem h]
  · simp only [indicator_of_notMem h, lintegral_zero]

end

end MathlibExt.KhesinClosed
