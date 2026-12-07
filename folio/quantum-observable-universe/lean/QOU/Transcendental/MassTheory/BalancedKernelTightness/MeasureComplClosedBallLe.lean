import QOU.Transcendental.MassTheory.BalancedKernelTightness.TailMeasureRealLe

/-!
# `BalancedKernelTightness`, step 2 of 7: `measure_compl_closedBall_le`

Split from `QOU.Transcendental.MassTheory.BalancedKernelTightness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelTightness.lean`.

Archimedean step: T3 measure_compl_closedBall_le
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat
open QOU.Archimedean.BalancedKernelConfluence

/-- The Markov tail bound in `ℝ≥0∞`, against the complement of the
compact window `[−R, R] = Metric.closedBall 0 R` — the shape consumed by
Mathlib's tightness API. -/
theorem measure_compl_closedBall_le {μ : Measure ℝ} [IsFiniteMeasure μ]
    (hint : Integrable (fun s : ℝ => s ^ 2) μ)
    {C R : ℝ} (hC : ∫ s, s ^ 2 ∂μ ≤ C) (hR : 0 < R) :
    μ (Metric.closedBall (0 : ℝ) R)ᶜ ≤ ENNReal.ofReal (C / R ^ 2) := by
  have hsub : (Metric.closedBall (0 : ℝ) R)ᶜ ⊆ {s : ℝ | R ≤ |s|} := by
    intro s hs
    simp only [Set.mem_compl_iff, Metric.mem_closedBall, Real.dist_eq,
      sub_zero, not_le] at hs
    exact hs.le
  calc μ (Metric.closedBall (0 : ℝ) R)ᶜ
      ≤ μ {s : ℝ | R ≤ |s|} := measure_mono hsub
    _ = ENNReal.ofReal (μ.real {s : ℝ | R ≤ |s|}) := by
        rw [measureReal_def, ENNReal.ofReal_toReal (measure_ne_top μ _)]
    _ ≤ ENNReal.ofReal (C / R ^ 2) :=
        ENNReal.ofReal_le_ofReal (tail_measureReal_le hint hC hR)

/-! ## Tightness from a uniform second-moment bound (PROVED) -/

end QOU.Archimedean.BalancedKernelTightness
