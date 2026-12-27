import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.EdgeBound
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.KernelCover
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.LinkGrid
import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.MeanKap
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge
import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.ContinuousOnOfPiecewise

/-!
# The linking integral of two families of curves has an integrable bound

Take a kernel with the inverse-square bound on a closed manifold. Take two families of curves
that run near two different points. Then the linking integral `kI K (a p x) (b q y)` has a
measurable bound almost everywhere, and the bound has finite mean (`exists_edge_bound`).

The bound is `edgeBound` for the kernel cover function. The families stay apart for almost every
pair. Their speeds are bounded. Each time slice of the cover function has finite mean by
`mean_kap`. A family is measurable jointly in the point and the time, because it is continuous in
the time and measurable in the point.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] [CompactSpace M] {ν : Measure M} [IsFiniteMeasure ν] {P Q : Type*}
  {μ : ThreeForm I M}

/-- The curve with its time clamped to `[0, 1]`. -/
def clampC (c : M → ℝ → M) (x : M) (t : ℝ) : M := c x (projIcc 0 1 zero_le_one t)

omit [IsManifold I ∞ M] [CompactSpace M] in
lemma measurable_clampC {m : M} {a : P → M → ℝ → M} (ha : Fam I ν m a) (p : P) :
    Measurable fun z : M × ℝ => clampC (a p) z.1 z.2 := by
  have hu : Measurable (Function.uncurry fun (i : Icc (0 : ℝ) 1) (x : M) => a p x i) := by
    refine measurable_uncurry_of_continuous_of_measurable (fun x => ?_) fun i => ha.meas p i i.2
    exact continuousOn_iff_continuous_restrict.1 (continuousOn_of_piecewise (ha.smooth p x))
  have hp : Measurable fun z : M × ℝ => (projIcc (0 : ℝ) 1 zero_le_one z.2, z.1) :=
    (continuous_projIcc.measurable.comp measurable_snd).prodMk measurable_fst
  exact hu.comp hp

lemma edgeBound_clampC (c : ℝ) (F : M × M → ℝ≥0∞) (a b : M → ℝ → M) :
    edgeBound c F (clampC a) (clampC b) = edgeBound c F a b := funext fun w => by
  unfold edgeBound
  congr 1
  refine setLIntegral_congr_fun (measurableSet_Icc.prod measurableSet_Icc) fun q hq => ?_
  simp only [clampC]
  rw [projIcc_of_mem _ hq.1, projIcc_of_mem _ hq.2]

/-- **The linking integral of two families near different points has an integrable bound.** -/
theorem exists_edge_bound (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {G : Metric2 I M} (hG : IsMetric G)
    {K : Kernel I M} (hK : HasInverseSquareBound G K) {m m' : M} (hm : m ≠ m')
    {a : P → M → ℝ → M} (ha : Fam I ν m a) {b : Q → M → ℝ → M} (hb : Fam I ν m' b) (p : P)
    (q : Q) : ∃ Φ : M × M → ℝ≥0∞, Measurable Φ ∧
      (∀ᵐ w ∂(ν.prod ν), ‖kI K (a p w.1) (b q w.2)‖ₑ ≤ Φ w) ∧ nB ν Φ ≠ ⊤ := by
  obtain ⟨s, k, R, C, hC, hk, -, hKF⟩ := exists_kernel_cover hI hG hK
  set F : M × M → ℝ≥0∞ := fun z => ∑ i ∈ s, kap (k i) (R i) z.1 z.2 + 1
  have hF : Measurable F := (Finset.measurable_sum _ fun i _ => measurable_kap (k i) (R i)).add
    measurable_const
  obtain ⟨Ca, hCa, hsa⟩ := ha.speed _ (isGauge_len hI hG)
  obtain ⟨Cb, -, hsb⟩ := hb.speed _ (isGauge_len hI hG)
  have hoff := hb.off hm
  choose D hD hDle using fun i => mean_kap hI hμ hν ha hoff (fun q t ht => hb.meas q t ht) (hk i)
    (R i)
  set c := C * (Ca * Cb)
  refine ⟨edgeBound c F (clampC (a p)) (clampC (b q)),
    measurable_edgeBound c hF (measurable_clampC ha p) (measurable_clampC hb q), ?_, ?_⟩
  · rw [edgeBound_clampC]
    refine ae_enorm_kI_le hC (fun x y hxy v w => hKF x y hxy v w) hCa (hsa p) (hsb q) ?_
    filter_upwards [ae_apart_fam ha hb hm p q] with w hw r hr
    exact hw _ hr.1 _ hr.2
  · refine ne_top_of_le_ne_top ?_ (nB_edgeBound_le (ν := ν) c hF (measurable_clampC ha p)
      (measurable_clampC hb q) (E := ∑ i ∈ s, D i + ν univ * ν univ) fun u hu t ht => ?_)
    · have h1 : ν univ ≠ ⊤ := measure_ne_top _ _
      exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top (ENNReal.add_ne_top.2
        ⟨ENNReal.sum_ne_top.2 fun i _ => hD i, ENNReal.mul_ne_top h1 h1⟩)
    have hm1 : ∀ i, Measurable fun w : M × M => kap (k i) (R i) (a p w.1 u) (b q w.2 t) := fun i =>
      (measurable_kap (k i) (R i)).comp (((ha.meas p u hu).comp measurable_fst).prodMk
        ((hb.meas q t ht).comp measurable_snd))
    simp only [clampC, F]
    rw [projIcc_of_mem _ hu, projIcc_of_mem _ ht]
    rw [lintegral_add_right _ measurable_const, lintegral_finset_sum _ fun i _ => hm1 i,
      lintegral_const, ← univ_prod_univ, Measure.prod_prod, one_mul]
    gcongr with i
    rw [lintegral_prod _ (hm1 i).aemeasurable]
    exact hDle i p q u hu t ht

end

end MathlibExt.KhesinClosed
