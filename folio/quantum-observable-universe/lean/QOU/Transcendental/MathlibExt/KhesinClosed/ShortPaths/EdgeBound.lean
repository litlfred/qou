import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.AbsIntLe
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.SquareSplit
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.EdgeMean

/-!
# A measurable bound on the linking integral of two families of curves

Take two families of curves `a x` and `b y` on the unit square, with bounded speeds. Assume the
kernel is at most `C · |v| · |w| · F (x, y)` off the diagonal, and assume almost every pair of
curves stays apart. Then `kI K (a x) (b y)` is at most the measurable function
`edgeBound F a b (x, y) = C · Ca · Cb · ∫_{[0,1]²} F (a x s, b y t)` almost everywhere
(`ae_enorm_kI_le`). If each slice `∫ F (a x s, b y t)` has mean at most `E`, then the bound has
mean at most `C · Ca · Cb · E` (`nB_edgeBound_le`).

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M}
  {G : Metric2 I M}

/-- The bound `C · Ca · Cb · ∫_{[0,1]²} F (a x s, b y t)`. -/
def edgeBound (c : ℝ) (F : M × M → ℝ≥0∞) (a b : M → ℝ → M) (w : M × M) : ℝ≥0∞ :=
  ENNReal.ofReal c * ∫⁻ q in usq, F (a w.1 q.1, b w.2 q.2)

lemma measurable_edgeBound (c : ℝ) {F : M × M → ℝ≥0∞} (hF : Measurable F) {a b : M → ℝ → M}
    (ha : Measurable fun z : M × ℝ => a z.1 z.2) (hb : Measurable fun z : M × ℝ => b z.1 z.2) :
    Measurable (edgeBound c F a b) := by
  have hm : Measurable fun z : (M × M) × (ℝ × ℝ) => F (a z.1.1 z.2.1, b z.1.2 z.2.2) :=
    hF.comp ((ha.comp (measurable_fst.fst.prodMk measurable_snd.fst)).prodMk
      (hb.comp (measurable_fst.snd.prodMk measurable_snd.snd)))
  exact measurable_const.mul (hm.lintegral_prod_right' (ν := volume.restrict usq))

/-- **The linking integral of two curves is at most the edge bound**, almost everywhere. -/
theorem ae_enorm_kI_le {K : Kernel I M} {F : M × M → ℝ≥0∞} {C : ℝ} (hC : 0 ≤ C)
    (hKF : ∀ x y : M, x ≠ y → ∀ (v : TangentSpace I x) (w : TangentSpace I y),
      ‖K x y v w‖ₑ ≤ ENNReal.ofReal (C * (len G x v * len G y w)) * F (x, y))
    {a b : M → ℝ → M} {Ca Cb : ℝ} (hCa : 0 ≤ Ca)
    (ha : ∀ x, ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → len G (a x s) (vel (a x) s) ≤ Ca)
    (hb : ∀ y, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → len G (b y t) (vel (b y) t) ≤ Cb)
    (hne : ∀ᵐ w ∂(ν.prod ν), ∀ q ∈ usq, a w.1 q.1 ≠ b w.2 q.2) :
    ∀ᵐ w ∂(ν.prod ν), ‖kI K (a w.1) (b w.2)‖ₑ ≤ edgeBound (C * (Ca * Cb)) F a b w := by
  filter_upwards [hne] with w hw
  refine (enorm_integral_le_lintegral_enorm _).trans ?_
  refine absInt_le hC hKF (measurableSet_Icc.prod measurableSet_Icc) hCa hw ?_ ?_
  · filter_upwards [Measure.quasiMeasurePreserving_fst.ae (ha w.1)] with q h hq
    exact h hq.1
  · filter_upwards [Measure.quasiMeasurePreserving_snd.ae (hb w.2)] with q h hq
    exact h hq.2

/-- **The edge bound has finite mean** when every slice does. -/
theorem nB_edgeBound_le [SFinite ν] (c : ℝ) {F : M × M → ℝ≥0∞} (hF : Measurable F)
    {a b : M → ℝ → M} (ha : Measurable fun z : M × ℝ => a z.1 z.2)
    (hb : Measurable fun z : M × ℝ => b z.1 z.2) {E : ℝ≥0∞}
    (hE : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      ∫⁻ w, F (a w.1 s, b w.2 t) ∂(ν.prod ν) ≤ E) :
    nB ν (edgeBound c F a b) ≤ ENNReal.ofReal c * E := by
  have hm : Measurable fun z : (M × M) × (ℝ × ℝ) => F (a z.1.1 z.2.1, b z.1.2 z.2.2) :=
    hF.comp ((ha.comp (measurable_fst.fst.prodMk measurable_snd.fst)).prodMk
      (hb.comp (measurable_fst.snd.prodMk measurable_snd.snd)))
  unfold nB edgeBound
  rw [lintegral_const_mul _ (hm.lintegral_prod_right' (ν := volume.restrict usq))]
  gcongr
  rw [lintegral_lintegral_swap hm.aemeasurable]
  calc ∫⁻ q in usq, ∫⁻ w, F (a w.1 q.1, b w.2 q.2) ∂(ν.prod ν)
      ≤ ∫⁻ _ in usq, E := setLIntegral_mono measurable_const fun q hq => hE _ hq.1 _ hq.2
    _ = E := by
        rw [setLIntegral_const, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc]
        simp

end

end MathlibExt.KhesinClosed
