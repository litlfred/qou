import QOU.Transcendental.MathlibExt.CompactParameterIntegral.ExistsBallBound

/-!
# Smoothness of integrals over a compact set of parameters, step 2 of 4: `hasFDerivAt_integral`

The overview is in `QOU.Transcendental.MathlibExt.CompactParameterIntegral`.

Archimedean step: T3 `CompactParameter.hasFDerivAt_integral`
-/

namespace MathlibExt.CompactParameter

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff

universe u v w

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E] {P : Type w}
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P] {μ : Measure P}
  [IsFiniteMeasureOnCompacts μ] {K : Set P}

/-- The derivative of `f(x, p)` in the variable `x`. -/
noncomputable def fderivFst {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (f : E × P → V)
    (z : E × P) : E →L[ℝ] V :=
  (fderiv ℝ f z).comp (ContinuousLinearMap.inl ℝ E P)

/-- Differentiation under the integral sign over a compact set, for a `C¹` integrand. -/
theorem hasFDerivAt_integral {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (hK : IsCompact K) {W : Set (E × P)} (hW : IsOpen W) {f : E × P → V} (hf : ContDiffOn ℝ 1 f W)
    {x : E} (hx : ∀ p ∈ K, (x, p) ∈ W) :
    HasFDerivAt (fun y => ∫ p in K, f (y, p) ∂μ) (∫ p in K, fderivFst f (x, p) ∂μ) x := by
  have hf' : ContinuousOn (fderivFst f) W :=
    (hf.continuousOn_fderiv_of_isOpen hW (by simp)).clm_comp continuousOn_const
  obtain ⟨ε, hε, C, hC⟩ := exists_ball_bound hK hW hf' hx
  have hs {V' : Type _} [NormedAddCommGroup V'] {g : E × P → V'} (hg : ContinuousOn g W) {y : E}
      (hy : ∀ p ∈ K, (y, p) ∈ W) : ContinuousOn (fun p => g (y, p)) K :=
    hg.comp (Continuous.prodMk_right y).continuousOn hy
  refine hasFDerivAt_integral_of_dominated_of_fderiv_le (𝕜 := ℝ) (μ := μ.restrict K)
    (F := fun y p => f (y, p)) (F' := fun y p => fderivFst f (y, p)) (bound := fun _ => C)
    (ball_mem_nhds x hε) ?_ ?_ ?_ ?_ (integrableOn_const hK.measure_lt_top.ne) ?_
  · filter_upwards [ball_mem_nhds x hε] with y hy
    exact (hf.continuousOn.comp (Continuous.prodMk_right y).continuousOn
      fun p hp => (hC y hy p hp).1).aestronglyMeasurable_of_isCompact hK hK.measurableSet
  · exact (hf.continuousOn.comp (Continuous.prodMk_right x).continuousOn hx).integrableOn_compact hK
  · exact (hs hf' hx).aestronglyMeasurable_of_isCompact hK hK.measurableSet
  · exact (ae_restrict_iff' hK.measurableSet).2 (Eventually.of_forall fun p hp y hy =>
      (hC y hy p hp).2)
  · refine (ae_restrict_iff' hK.measurableSet).2 (Eventually.of_forall fun p hp y hy => ?_)
    have h : HasFDerivAt f (fderiv ℝ f (y, p)) (y, p) :=
      ((hf.differentiableOn (by simp)).differentiableAt (hW.mem_nhds (hC y hy p hp).1)).hasFDerivAt
    exact h.comp y (hasFDerivAt_prodMk_left y p)

end MathlibExt.CompactParameter
