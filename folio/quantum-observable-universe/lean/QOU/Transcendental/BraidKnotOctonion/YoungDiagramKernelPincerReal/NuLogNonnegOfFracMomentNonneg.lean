import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.HasDerivAtFracMomentZero

/-!
# `YoungDiagramKernelPincerReal`, step 32 of 33: `nu_log_nonneg_of_fracMoment_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 nu_log_nonneg_of_fracMoment_nonneg
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **The FMP ⇒ [A2] bridge**: if the fractional-moment family is nonnegative on any right
neighborhood `(0, ε)` of the boundary, the log moment is nonnegative — `0 = M(0) ≤ M(α)` near `0`
forces the one-sided derivative, which IS the [A2] quantity, to be `≥ 0`. -/
theorem nu_log_nonneg_of_fracMoment_nonneg (k : ℕ) {ε : ℝ} (hε : 0 < ε)
    (hFMP : ∀ α ∈ Set.Ioo (0 : ℝ) ε, 0 ≤ fracMoment k α) :
    0 ≤ ∑ v ∈ Finset.range (2 * k + 1), Real.log v * nuV k v := by
  have hD := (hasDerivAt_fracMoment_zero k).hasDerivWithinAt (s := Set.Ioi (0 : ℝ))
  rw [hasDerivWithinAt_iff_tendsto_slope,
    show Set.Ioi (0 : ℝ) \ {0} = Set.Ioi 0 from
      Set.diff_singleton_eq_self (by simp)] at hD
  refine ge_of_tendsto hD (Filter.eventually_of_mem (Ioo_mem_nhdsGT hε) ?_)
  intro α hα
  have hslope : slope (fracMoment k) 0 α = fracMoment k α / α := by
    rw [slope_def_field, fracMoment_zero, sub_zero, sub_zero]
  rw [hslope]
  exact div_nonneg (hFMP α hα) (le_of_lt hα.1)

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
