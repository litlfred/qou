import QOU.Transcendental.MathlibExt.CompactParameterIntegral.HasFDerivAtIntegral

/-!
# Smoothness of integrals over a compact set of parameters, step 3 of 4: `contDiffOn_integral_aux`

The overview is in `QOU.Transcendental.MathlibExt.CompactParameterIntegral`.

Archimedean step: T3 `CompactParameter.contDiffOn_integral_aux`
-/

namespace MathlibExt.CompactParameter

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff

universe u v w

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E] {P : Type w}
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P] {μ : Measure P}
  [IsFiniteMeasureOnCompacts μ] {K : Set P}

theorem contDiffOn_integral_aux (hK : IsCompact K) {W : Set (E × P)} (hW : IsOpen W) {U : Set E}
    (hU : IsOpen U) (hUW : ∀ x ∈ U, ∀ p ∈ K, (x, p) ∈ W) (n : ℕ) :
    ∀ {V : Type max u v} [NormedAddCommGroup V] [NormedSpace ℝ V] {f : E × P → V},
      ContDiffOn ℝ n f W → ContDiffOn ℝ n (fun x => ∫ p in K, f (x, p) ∂μ) U := by
  induction n with
  | zero =>
    intro V _ _ f hf
    refine contDiffOn_zero.2 fun x hx => ContinuousAt.continuousWithinAt ?_
    have hc := contDiffOn_zero.1 hf
    obtain ⟨ε, hε, C, hC⟩ := exists_ball_bound hK hW hc (hUW x hx)
    refine continuousAt_of_dominated (μ := μ.restrict K) (bound := fun _ => C) ?_ ?_
      (integrableOn_const hK.measure_lt_top.ne) ?_
    · filter_upwards [ball_mem_nhds x hε] with y hy
      exact (hc.comp (Continuous.prodMk_right y).continuousOn
        fun p hp => (hC y hy p hp).1).aestronglyMeasurable_of_isCompact hK hK.measurableSet
    · filter_upwards [ball_mem_nhds x hε] with y hy
      exact (ae_restrict_iff' hK.measurableSet).2 (Eventually.of_forall fun p hp =>
        (hC y hy p hp).2)
    · refine (ae_restrict_iff' hK.measurableSet).2 (Eventually.of_forall fun p hp => ?_)
      have h : ContinuousAt (fun y : E => (y, p)) x := (Continuous.prodMk_left p).continuousAt
      exact ContinuousAt.comp (f := fun y : E => (y, p))
        (hc.continuousAt (hW.mem_nhds (hUW x hx p hp))) h
  | succ n ih =>
    intro V _ _ f hf
    have h1 : ContDiffOn ℝ 1 f W := hf.of_le (by exact_mod_cast Nat.le_add_left 1 n)
    have hd (x : E) (hx : x ∈ U) := hasFDerivAt_integral (μ := μ) hK hW h1 (hUW x hx)
    have h2 : ContDiffOn ℝ n (fderivFst f) W :=
      (hf.fderiv_of_isOpen hW le_rfl).clm_comp contDiffOn_const
    exact (contDiffOn_succ_iff_hasFDerivWithinAt_of_uniqueDiffOn (n := n) hU.uniqueDiffOn).2
      ⟨by simp, _, ih h2, fun x hx => (hd x hx).hasFDerivWithinAt⟩

end MathlibExt.CompactParameter
