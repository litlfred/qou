import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.ExistsLower
import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.ExistsDensityLe
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric.ChartMetricPos
import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral.DerivChart
import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.ExistsCountableMdiff
import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.ContinuousOnOfPiecewise
import Mathlib.MeasureTheory.Integral.DivergenceTheorem

/-!
# A curve in a chart ball is at least as long as its displacement

In a ball of a smooth chart, the speed in the chart is at most a constant times the speed of a
Riemannian metric (`exists_chart_speed_le_len`). A curve whose image in `ℝ³` moves by `d` has
`∫ ‖f'‖ ≥ d` (`ofReal_norm_sub_le_lintegral`). So a piecewise `C¹` curve that stays in the ball up
to the time `τ` has length at least a constant times the distance, in the chart, between its points
at the times `0` and `τ` (`ofReal_chart_dist_le_curveLength`).

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- **The displacement is at most the integral of the speed**, for a function that is
differentiable off a countable set. -/
lemma ofReal_norm_sub_le_lintegral {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [CompleteSpace F] {f : ℝ → F} {a b : ℝ} (hab : a ≤ b) {s : Set ℝ} (hs : s.Countable)
    (hc : ContinuousOn f (Icc a b)) (hd : ∀ x ∈ Ioo a b \ s, DifferentiableAt ℝ f x) :
    ENNReal.ofReal ‖f b - f a‖ ≤ ∫⁻ x in Icc a b, ‖deriv f x‖ₑ := by
  by_cases hfin : ∫⁻ x in Icc a b, ‖deriv f x‖ₑ = ⊤
  · rw [hfin]; exact le_top
  have hi : IntegrableOn (deriv f) (Icc a b) :=
    ⟨(stronglyMeasurable_deriv f).aestronglyMeasurable, lt_top_iff_ne_top.2 hfin⟩
  have heq := integral_eq_of_hasDerivAt_off_countable_of_le f (deriv f) hab hs hc
    (fun x hx => (hd x hx).hasDerivAt) ((intervalIntegrable_iff_integrableOn_Icc_of_le hab).2 hi)
  rw [← heq, intervalIntegral.integral_of_le hab, ← integral_Icc_eq_integral_Ioc]
  calc ENNReal.ofReal ‖∫ x in Icc a b, deriv f x‖
      ≤ ENNReal.ofReal (∫ x in Icc a b, ‖deriv f x‖) :=
        ENNReal.ofReal_le_ofReal (norm_integral_le_integral_norm _)
    _ = ∫⁻ x in Icc a b, ‖deriv f x‖ₑ := by
        rw [ofReal_integral_norm_eq_lintegral_enorm hi]

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  {G : Metric2 I M} {k : OpenPartialHomeomorph M R3}

/-- **In a chart ball, the speed in the chart is at most a constant times the length.** -/
lemma exists_chart_speed_le_len (hG : IsMetric G) (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (R : ℝ) : ∃ m : ℝ, 0 < m ∧ ∀ x ∈ chartCBall k R,
      ∀ v : TangentSpace I x, m * ‖(id (mfderiv I 𝓘(ℝ, R3) k x v) : R3)‖ ≤ len G x v := by
  obtain ⟨c, hc, hlow⟩ := exists_lower (contDiff_chartMetric hG hk hx).continuous
    (fun z v hv => chartMetric_pos hG hk z v hv) R
  refine ⟨√c, Real.sqrt_pos.2 hc, fun x ⟨hs, hR⟩ v => ?_⟩
  have hR' : nrm (k x) ≤ R := hR
  let w : R3 := mfderiv I 𝓘(ℝ, R3) k x v
  have h3 := hlow (k x) w ((norm_le_nrm _).trans hR')
  rw [chartMetric_apply] at h3
  simp only [w] at h3
  rw [hk.symm_comp hs] at h3
  erw [metric_congr G (k.left_inv hs)] at h3
  refine Real.le_sqrt_of_sq_le ?_
  rw [mul_pow, Real.sq_sqrt hc.le]
  exact h3

/-- **A curve in a chart ball is at least as long as its chart displacement**, up to a constant:
a piecewise `C¹` curve that stays in the ball up to the time `τ` has length at least `m` times the
distance, in the chart, between its points at the times `0` and `τ`. -/
lemma ofReal_chart_dist_le_curveLength (hG : IsMetric G) (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (R : ℝ) : ∃ m : ℝ, 0 < m ∧ ∀ b : ℝ → M, PiecewiseC1 I b 1 →
      ∀ τ ∈ Icc (0 : ℝ) 1, (∀ t ∈ Icc 0 τ, b t ∈ chartCBall k R) →
        ENNReal.ofReal (m * ‖k (b τ) - k (b 0)‖) ≤ curveLength G b := by
  obtain ⟨m, hm, hlen⟩ := exists_chart_speed_le_len hG hk hx R
  refine ⟨m, hm, fun b hb τ hτ hin => ?_⟩
  obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff hb
  have hbc := continuousOn_of_piecewise hb
  have hsub : Icc 0 τ ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc le_rfl hτ.2
  have hc : ContinuousOn (fun t => k (b t)) (Icc 0 τ) :=
    k.continuousOn.comp (hbc.mono hsub) fun t ht => (hin t ht).1
  have hd : ∀ t ∈ Ioo 0 τ \ C, DifferentiableAt ℝ (fun t => k (b t)) t := fun t ⟨ht, htC⟩ =>
    ((hk.mdiff (hin t (Ioo_subset_Icc_self ht)).1).hasMFDerivAt.comp t
      (hCd t ⟨hsub (Ioo_subset_Icc_self ht), htC⟩).hasMFDerivAt).hasFDerivAt.differentiableAt
  have h1 := ofReal_norm_sub_le_lintegral hτ.1 hC hc hd
  have hae : ∀ᵐ t ∂(volume.restrict (Icc (0 : ℝ) τ)),
      ENNReal.ofReal m * ‖deriv (fun t => k (b t)) t‖ₑ ≤
        ENNReal.ofReal (len G (b t) (vel b t)) := by
    rw [ae_restrict_iff' measurableSet_Icc]
    filter_upwards [hC.ae_notMem volume] with t htC ht
    rw [← ofReal_norm_eq_enorm, deriv_chart hk (hCd t ⟨hsub ht, htC⟩) (hin t ht).1,
      ← ENNReal.ofReal_mul hm.le]
    exact ENNReal.ofReal_le_ofReal (hlen _ (hin t ht) _)
  calc ENNReal.ofReal (m * ‖k (b τ) - k (b 0)‖)
      = ENNReal.ofReal m * ENNReal.ofReal ‖k (b τ) - k (b 0)‖ := ENNReal.ofReal_mul hm.le
    _ ≤ ENNReal.ofReal m * ∫⁻ t in Icc 0 τ, ‖deriv (fun t => k (b t)) t‖ₑ := by gcongr
    _ = ∫⁻ t in Icc 0 τ, ENNReal.ofReal m * ‖deriv (fun t => k (b t)) t‖ₑ :=
        (lintegral_const_mul' _ _ ENNReal.ofReal_ne_top).symm
    _ ≤ ∫⁻ t in Icc 0 τ, ENNReal.ofReal (len G (b t) (vel b t)) := lintegral_mono_ae hae
    _ ≤ curveLength G b := lintegral_mono_set hsub

end

end MathlibExt.KhesinClosed
