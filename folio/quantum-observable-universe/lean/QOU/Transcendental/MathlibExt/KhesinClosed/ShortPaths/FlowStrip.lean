import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.KernelCover

/-!
# Averages along a measure-preserving flow

If the flow `g` preserves `ν` and `∫ F dν ≤ D`, then the average over `y` of the integral of
`F (g t y)` over `t ∈ [0, T]` is at most `T · D` (`lintegral_flow_le`). This is how the part of the
linking integral that pairs a path with a long orbit grows only linearly in the length `T` of the
orbit: the kernel bound `exists_kernel_cover` reduces it to the chart Gauss kernels `kap`, whose
integral in one variable is bounded (`exists_kap_le`).

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MeasurableSpace M] {ν : Measure M} [SFinite ν]

/-- **Averages along a measure-preserving flow grow linearly in time.** -/
lemma lintegral_flow_le {F : M → ℝ≥0∞} (hF : Measurable F) {g : ℝ → M → M}
    (hg : ∀ t, MeasurePreserving (g t) ν ν) (hgm : Measurable fun z : M × ℝ => g z.2 z.1)
    {D : ℝ≥0∞} (hD : ∫⁻ y, F y ∂ν ≤ D) (T : ℝ) :
    ∫⁻ y, (∫⁻ t in Icc 0 T, F (g t y)) ∂ν ≤ ENNReal.ofReal T * D := by
  have hm : Measurable fun z : M × ℝ => F (g z.2 z.1) := hF.comp hgm
  rw [lintegral_lintegral_swap hm.aemeasurable]
  calc ∫⁻ t in Icc 0 T, ∫⁻ y, F (g t y) ∂ν = ∫⁻ _ in Icc 0 T, ∫⁻ y, F y ∂ν := by
        refine setLIntegral_congr_fun measurableSet_Icc fun t _ => ?_
        exact (hg t).lintegral_comp hF
    _ ≤ ∫⁻ _ in Icc 0 T, D := lintegral_mono fun _ => hD
    _ = ENNReal.ofReal T * D := by
        rw [setLIntegral_const, Real.volume_Icc, sub_zero, mul_comm]

end MathlibExt.KhesinClosed
