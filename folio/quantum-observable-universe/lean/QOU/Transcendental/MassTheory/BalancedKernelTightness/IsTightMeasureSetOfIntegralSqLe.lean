import QOU.Transcendental.MassTheory.BalancedKernelTightness.MeasureComplClosedBallLe

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `BalancedKernelTightness`, step 3 of 7: `isTightMeasureSet_of_integral_sq_le`

Split from `QOU.Transcendental.MassTheory.BalancedKernelTightness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelTightness.lean`.

Archimedean step: T3 isTightMeasureSet_of_integral_sq_le
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat
open QOU.Archimedean.BalancedKernelConfluence

/-- **Uniform second moment ⇒ tight.** A family of Borel probability
measures on `ℝ` with a single bound `∫ s² ∂(μs i) ≤ C` for every `i` is
tight: the compact windows `[−R, R]` catch mass `≥ 1 − C/R²` of every
member simultaneously (Markov), and `C/R² → 0`. -/
theorem isTightMeasureSet_of_integral_sq_le {ι : Type*}
    (μs : ι → Measure ℝ) [∀ i, IsProbabilityMeasure (μs i)]
    (hint : ∀ i, Integrable (fun s : ℝ => s ^ 2) (μs i))
    {C : ℝ} (hC : ∀ i, ∫ s, s ^ 2 ∂(μs i) ≤ C) :
    IsTightMeasureSet (Set.range μs) := by
  refine isTightMeasureSet_of_tendsto_measure_compl_closedBall
    (x := (0 : ℝ)) ?_
  have hupper : ∀ᶠ r : ℝ in atTop,
      (⨆ μ ∈ Set.range μs, μ (Metric.closedBall (0 : ℝ) r)ᶜ)
        ≤ ENNReal.ofReal (C / r ^ 2) := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
    refine iSup₂_le ?_
    rintro μ ⟨i, rfl⟩
    exact measure_compl_closedBall_le (hint i) (hC i) hr
  have hzero :
      Tendsto (fun r : ℝ => ENNReal.ofReal (C / r ^ 2)) atTop (𝓝 0) := by
    have hdiv : Tendsto (fun r : ℝ => C / r ^ 2) atTop (𝓝 0) :=
      Tendsto.div_atTop tendsto_const_nhds
        (tendsto_pow_atTop (two_ne_zero))
    simpa using ENNReal.tendsto_ofReal hdiv
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hzero
    (Filter.Eventually.of_forall fun r => zero_le) hupper

end QOU.Archimedean.BalancedKernelTightness
