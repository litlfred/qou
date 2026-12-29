import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The first variation of an integral, and the lemma of du Bois-Reymond: `first_variation`

One step towards `du_bois_reymond`; see `FirstVariation.lean`.

Archimedean step: T3 first_variation
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral

/-- The first variation at a minimum vanishes. -/
theorem first_variation {T V : Type*} [MeasurableSpace T] {μ : Measure T} [IsFiniteMeasure μ]
    [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V] {Φ : V → ℝ}
    (hΦ : ContDiff ℝ 1 Φ) {x y : T → V} (hx : AEStronglyMeasurable x μ)
    (hy : AEStronglyMeasurable y μ) {B : ℝ} (hxB : ∀ᵐ t ∂μ, ‖x t‖ ≤ B) (hyB : ∀ᵐ t ∂μ, ‖y t‖ ≤ B)
    (hmin : ∀ s : ℝ, ∫ t, Φ (x t) ∂μ ≤ ∫ t, Φ (x t + s • y t) ∂μ) :
    Integrable (fun t => fderiv ℝ Φ (x t) (y t)) μ ∧ ∫ t, fderiv ℝ Φ (x t) (y t) ∂μ = 0 := by
  have hd := hΦ.differentiable one_ne_zero
  have hdc : Continuous (fderiv ℝ Φ) := hΦ.continuous_fderiv one_ne_zero
  have hK : IsCompact (Metric.closedBall (0 : V) (B + B)) := isCompact_closedBall _ _
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn hdc.continuousOn
  obtain ⟨D, hD⟩ := hK.exists_bound_of_continuousOn hΦ.continuous.continuousOn
  have hball : ∀ᵐ t ∂μ, ∀ s ∈ Metric.ball (0 : ℝ) 1,
      x t + s • y t ∈ Metric.closedBall (0 : V) (B + B) := by
    filter_upwards [hxB, hyB] with t h1 h2 s hs
    rw [mem_closedBall_zero_iff]
    rw [mem_ball_zero_iff, Real.norm_eq_abs] at hs
    calc _ ≤ ‖x t‖ + |s| * ‖y t‖ := by
          rw [← Real.norm_eq_abs, ← norm_smul]; exact norm_add_le _ _
      _ ≤ B + 1 * B := by gcongr
      _ = _ := by ring
  have h0 : (0 : ℝ) ∈ Metric.ball (0 : ℝ) 1 := Metric.mem_ball_self one_pos
  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := μ) (𝕜 := ℝ) (s := Metric.ball (0 : ℝ) 1)
    (x₀ := (0 : ℝ)) (F := fun s t => Φ (x t + s • y t))
    (F' := fun s t => fderiv ℝ Φ (x t + s • y t) (y t)) (bound := fun _ => C * B) (Metric.ball_mem_nhds 0 one_pos)
    (Eventually.of_forall fun s => hΦ.continuous.comp_aestronglyMeasurable
        (hx.add (hy.const_smul s)))
    ?_ ?_ ?_ (integrable_const _) ?_
  · have h1 : IsLocalMin (fun s : ℝ => ∫ t, Φ (x t + s • y t) ∂μ) 0 :=
      Eventually.of_forall fun s => by simpa using hmin s
    have h2 := h1.hasDerivAt_eq_zero key.2
    refine ⟨by simpa using key.1, by simpa using h2⟩
  · refine Integrable.of_bound (hΦ.continuous.comp_aestronglyMeasurable
      (hx.add (hy.const_smul 0))) D ?_
    filter_upwards [hball] with t ht using hD _ (ht 0 h0)
  · exact ((hdc.comp_aestronglyMeasurable (hx.add (hy.const_smul 0))).prodMk hy)
      |> (isBoundedBilinearMap_apply.continuous.comp_aestronglyMeasurable ·)
  · filter_upwards [hball, hyB] with t h1 h2 s hs
    exact (ContinuousLinearMap.le_opNorm _ _).trans (mul_le_mul (hC _ (h1 s hs)) h2
      (norm_nonneg _) ((norm_nonneg _).trans (hC _ (h1 s hs))))
  · filter_upwards with t s hs
    have h1 : HasDerivAt (fun s : ℝ => x t + s • y t) (y t) s := by
      simpa using ((hasDerivAt_id s).smul_const (y t)).const_add (x t)
    exact ((hd _).hasFDerivAt.comp_hasDerivAt s h1)

end MathlibExt.KhesinClosed
