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

/-- **The mean over pairs of a kernel along a path piece and an orbit.** If `∫ F (z, y) dν(y) ≤ D`
for every `z`, then the mean over `(x, y)` of the integral of `F (a x s, g t y)` over
`(s, t) ∈ A × [0, T]` is at most `ν(M) · |A| · T · D`. -/
lemma lintegral_strip_le {F : M × M → ℝ≥0∞} (hF : Measurable F) {g : ℝ → M → M}
    (hg : ∀ t, MeasurePreserving (g t) ν ν) (hgm : Measurable fun z : M × ℝ => g z.2 z.1)
    {a : M → ℝ → M} (ham : Measurable fun z : M × ℝ => a z.1 z.2) {D : ℝ≥0∞}
    (hD : ∀ z, ∫⁻ y, F (z, y) ∂ν ≤ D) {A : Set ℝ} (T : ℝ) :
    ∫⁻ x, ∫⁻ y, (∫⁻ q in A ×ˢ Icc 0 T, F (a x q.1, g q.2 y)) ∂ν ∂ν ≤
      ν univ * (volume A * ENNReal.ofReal T * D) := by
  have hx : ∀ x, ∫⁻ y, (∫⁻ q in A ×ˢ Icc 0 T, F (a x q.1, g q.2 y)) ∂ν ≤
      volume A * ENNReal.ofReal T * D := fun x => by
    have hm : Measurable fun z : M × (ℝ × ℝ) => F (a x z.2.1, g z.2.2 z.1) :=
      hF.comp ((ham.comp (measurable_const.prodMk measurable_snd.fst)).prodMk
        (hgm.comp (measurable_fst.prodMk measurable_snd.snd)))
    rw [lintegral_lintegral_swap hm.aemeasurable]
    calc ∫⁻ q in A ×ˢ Icc 0 T, ∫⁻ y, F (a x q.1, g q.2 y) ∂ν
        = ∫⁻ q in A ×ˢ Icc 0 T, ∫⁻ y, F (a x q.1, y) ∂ν := by
          refine lintegral_congr fun q => ?_
          exact (hg q.2).lintegral_comp (f := fun y => F (a x q.1, y))
            (hF.comp (measurable_const.prodMk measurable_id))
      _ ≤ ∫⁻ _ in A ×ˢ Icc 0 T, D := lintegral_mono fun q => hD _
      _ = volume A * ENNReal.ofReal T * D := by
          rw [setLIntegral_const, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc,
            sub_zero]
          ring
  calc ∫⁻ x, ∫⁻ y, (∫⁻ q in A ×ˢ Icc 0 T, F (a x q.1, g q.2 y)) ∂ν ∂ν
      ≤ ∫⁻ _, volume A * ENNReal.ofReal T * D ∂ν := lintegral_mono hx
    _ = ν univ * (volume A * ENNReal.ofReal T * D) := by rw [lintegral_const, mul_comm]

/-- `lintegral_strip_le` with the orbit in the first place and the path in the second. -/
lemma lintegral_strip_le' {F : M × M → ℝ≥0∞} (hF : Measurable F) {g : ℝ → M → M}
    (hg : ∀ t, MeasurePreserving (g t) ν ν) (hgm : Measurable fun z : M × ℝ => g z.2 z.1)
    {a : M → ℝ → M} (ham : Measurable fun z : M × ℝ => a z.1 z.2) {D : ℝ≥0∞}
    (hD : ∀ z, ∫⁻ x, F (x, z) ∂ν ≤ D) (T : ℝ) (A : Set ℝ) :
    ∫⁻ y, ∫⁻ x, (∫⁻ q in Icc 0 T ×ˢ A, F (g q.1 x, a y q.2)) ∂ν ∂ν ≤
      ν univ * (ENNReal.ofReal T * volume A * D) := by
  have hy : ∀ y, ∫⁻ x, (∫⁻ q in Icc 0 T ×ˢ A, F (g q.1 x, a y q.2)) ∂ν ≤
      ENNReal.ofReal T * volume A * D := fun y => by
    have hm : Measurable fun z : M × (ℝ × ℝ) => F (g z.2.1 z.1, a y z.2.2) :=
      hF.comp ((hgm.comp (measurable_fst.prodMk measurable_snd.fst)).prodMk
        (ham.comp (measurable_const.prodMk measurable_snd.snd)))
    rw [lintegral_lintegral_swap hm.aemeasurable]
    calc ∫⁻ q in Icc 0 T ×ˢ A, ∫⁻ x, F (g q.1 x, a y q.2) ∂ν
        = ∫⁻ q in Icc 0 T ×ˢ A, ∫⁻ x, F (x, a y q.2) ∂ν := by
          refine lintegral_congr fun q => ?_
          exact (hg q.1).lintegral_comp (f := fun x => F (x, a y q.2))
            (hF.comp (measurable_id.prodMk measurable_const))
      _ ≤ ∫⁻ _ in Icc 0 T ×ˢ A, D := lintegral_mono fun q => hD _
      _ = ENNReal.ofReal T * volume A * D := by
          rw [setLIntegral_const, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc,
            sub_zero]
          ring
  calc ∫⁻ y, ∫⁻ x, (∫⁻ q in Icc 0 T ×ˢ A, F (g q.1 x, a y q.2)) ∂ν ∂ν
      ≤ ∫⁻ _, ENNReal.ofReal T * volume A * D ∂ν := lintegral_mono hy
    _ = ν univ * (ENNReal.ofReal T * volume A * D) := by rw [lintegral_const, mul_comm]

end MathlibExt.KhesinClosed
