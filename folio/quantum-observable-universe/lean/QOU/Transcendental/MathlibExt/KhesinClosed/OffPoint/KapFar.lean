import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.OffCurve

/-!
# The mean of the kernel over two families of curves: `kap_far`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 kap_far
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν : Measure M} {P Q : Type*} {m : M}

omit [MeasurableSpace M] in
/-- The kernel is bounded if one point is near `m` and the other one is not. -/
lemma kap_far {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) (R : ℝ) {U : Set M}
    (hU : U ∈ 𝓝 m) : ∃ V ∈ 𝓝 m, ∃ B : ℝ≥0∞, B ≠ ⊤ ∧ ∀ z ∈ V, ∀ w ∉ U, kap k R z w ≤ B := by
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 hU
  have h1 : UniformContinuousOn k.symm {z : R3 | nrm z ≤ R} :=
    (isCompact_nrm_le R).uniformContinuousOn_of_continuous
      (k.continuousOn_symm.mono (by rw [hk]; exact subset_univ _))
  obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 h1 (r / 2) (half_pos hr)
  refine ⟨_, Metric.ball_mem_nhds m (half_pos hr), ENNReal.ofReal ((4 * Real.pi)⁻¹ * δ⁻¹ ^ 2),
    ENNReal.ofReal_ne_top, fun z hz w hw => ?_⟩
  by_cases hzR : z ∈ k.source ∧ nrm (k z) ≤ R
  · by_cases hwR : w ∈ k.source ∧ nrm (k w) ≤ R
    · rw [kap_of_mem hzR hwR]
      have h3 : δ ≤ dist (k z) (k w) := by
        by_contra h
        have h4 := h2 _ hzR.2 _ hwR.2 (not_le.1 h)
        rw [k.left_inv hzR.1, k.left_inv hwR.1] at h4
        refine hw (hrU ?_)
        rw [Metric.mem_ball] at hz ⊢
        rw [dist_comm] at h4
        linarith [dist_triangle w z m]
      have h5 : δ ≤ nrm (k z - k w) := by
        rw [dist_eq_norm] at h3; exact h3.trans (norm_le_nrm _)
      refine ENNReal.ofReal_le_ofReal ?_
      unfold AsymptoticLinking.ker
      have h6 : (nrm (k z - k w))⁻¹ ≤ δ⁻¹ := inv_anti₀ hδ h5
      have h7 : 0 ≤ (nrm (k z - k w))⁻¹ := inv_nonneg.2 (nrm_nonneg _)
      have := Real.pi_pos
      gcongr
    · have h3 : kap k R z w = 0 := by
        change _ * (chartCBall k R).indicator _ w * _ = _
        rw [indicator_of_notMem (show w ∉ chartCBall k R from hwR), mul_zero, zero_mul]
      rw [h3]; exact zero_le _
  · have h3 : kap k R z w = 0 := by
      change (chartCBall k R).indicator _ z * _ * _ = _
      rw [indicator_of_notMem (show z ∉ chartCBall k R from hzR), zero_mul, zero_mul]
    rw [h3]; exact zero_le _

end

end MathlibExt.KhesinClosed
