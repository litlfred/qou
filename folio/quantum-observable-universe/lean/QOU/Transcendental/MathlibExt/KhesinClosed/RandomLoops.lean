import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.DblEqLineK

/-!
# Random curves that are spread out over the manifold

A family of random curves is spread out (`Scatter`) if at each time the law of the point of the
curve is at most a constant times the volume. The mean of the kernel along such curves is bounded
(`Scatter.mean_line`), and so are the means of the double integrals of the kernel with other random
curves (`Scatter.mean_dbl_left`) and of the angle by which the curve turns around a point
(`swingAt_le_line`).

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z Z' : Type*} [MeasurableSpace Z] [MeasurableSpace Z'] {P : Measure Z} {P' : Measure Z'}
  {ν : Measure M} {S S' : Type*}
variable {a b : S → Z → ℝ → M}
variable [CompactSpace M] [BorelSpace M]
variable [IsManifold I ∞ M] {μ : ThreeForm I M} [IsFiniteMeasure ν] [SFinite P] [SFinite P']

omit [CompactSpace M] [IsFiniteMeasure ν] in
/-- **The mean of the double integral of the kernel.** -/
theorem Scatter.mean_dbl (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (ha : Scatter I P ν a)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) : ∃ B : ℝ≥0∞, B ≠ ⊤ ∧
      ∀ p, ∀ e : Z' → ℝ → M, (∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => e z t) →
        (∀ z, ContinuousOn (e z) (Icc 0 1)) →
          Measurable (fun w : Z × Z' => dbl k R (a p w.1) (e w.2)) ∧
            ∫⁻ w, dbl k R (a p w.1) (e w.2) ∂(P.prod P') ≤ B * P' univ := by
  obtain ⟨B, hB, h1⟩ := ha.mean_line hI hμ hν hk R
  refine ⟨B, hB, fun p e he hc => ?_⟩
  have hca := fun z => continuousOn_of_piecewise (ha.smooth p z)
  have m1 := measurable_lineK (measurable_cut' (ha.meas p) hca) k R
  have m2 := measurable_cut' he hc
  have m3 : Measurable fun v : (Z × Z') × ℝ => lineK k R (a p v.1.1) (e v.1.2 (cut v.2)) :=
    m1.comp (measurable_fst.fst.prodMk (m2.comp (measurable_fst.snd.prodMk measurable_snd)))
  have e1 : (fun w : Z × Z' => dbl k R (a p w.1) (e w.2)) = fun w => ∫⁻ t in Icc (0 : ℝ) 1,
      lineK k R (a p w.1) (e w.2 (cut t)) := funext fun w => dbl_eq_lineK (hca _) (hc _) k R
  refine ⟨by rw [e1]; exact m3.lintegral_prod_right', ?_⟩
  rw [e1, lintegral_lintegral_swap m3.aemeasurable]
  have h3 : ∀ t : ℝ, ∫⁻ w, lineK k R (a p w.1) (e w.2 (cut t)) ∂(P.prod P') ≤ B * P' univ :=
    fun t => by
      have m4 : Measurable fun w : Z × Z' => lineK k R (a p w.1) (e w.2 (cut t)) :=
        m3.comp (measurable_id.prodMk measurable_const)
      rw [lintegral_prod_symm _ m4.aemeasurable]
      refine (lintegral_mono fun z' => h1 p (e z' (cut t))).trans ?_
      rw [lintegral_const]
  refine (lintegral_mono h3).trans ?_
  simp

end

end MathlibExt.KhesinClosed
