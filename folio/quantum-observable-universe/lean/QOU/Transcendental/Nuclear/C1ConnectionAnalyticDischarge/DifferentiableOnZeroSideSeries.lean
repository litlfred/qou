import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ExistsNormZeroSideCoeffLe

/-!
# `C1ConnectionAnalyticDischarge`, step 6 of 33: `differentiableOn_zeroSideSeries`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 differentiableOn_zeroSideSeries
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **Holomorphy of the `0`-side series `G_t` on the open unit disc `Metric.ball 0 1`.** -/
theorem differentiableOn_zeroSideSeries (p q t : ℂ) (ht : t ≠ 0) (hp : 1 < ‖p‖) :
    DifferentiableOn ℂ (zeroSideSeries p q t) (Metric.ball (0 : ℂ) 1) := by
  obtain ⟨M, hM⟩ := exists_norm_zeroSideCoeff_le p q t ht hp
  have hM0 : 0 ≤ M := le_trans (norm_nonneg _) (hM 0)
  have hloc : TendstoLocallyUniformlyOn
      (fun (s : Finset ℕ) (z : ℂ) => ∑ k ∈ s, zeroSideCoeff p q t k * z ^ k)
      (zeroSideSeries p q t) atTop (Metric.ball (0 : ℂ) 1) := by
    rw [tendstoLocallyUniformlyOn_iff_forall_isCompact isOpen_ball]
    intro K hKsub hKcomp
    rcases K.eq_empty_or_nonempty with rfl | hKne
    · simp [TendstoUniformlyOn]
    · obtain ⟨z₀, hz₀K, hz₀max⟩ := hKcomp.exists_isMaxOn hKne continuous_norm.continuousOn
      set r : ℝ := ‖z₀‖ with hrdef
      have hr0 : 0 ≤ r := norm_nonneg z₀
      have hr1 : r < 1 := by simpa [mem_ball, dist_zero_right] using hKsub hz₀K
      have hsum : Summable (fun k : ℕ => M * r ^ k) :=
        (summable_geometric_of_lt_one hr0 hr1).mul_left M
      exact tendstoUniformlyOn_tsum hsum fun k z hzK => by
        rw [norm_mul, norm_pow]
        exact mul_le_mul (hM k) (pow_le_pow_left₀ (norm_nonneg z) (hz₀max hzK) k)
          (pow_nonneg (norm_nonneg z) k) hM0
  refine hloc.differentiableOn (Eventually.of_forall fun s => ?_) isOpen_ball
  exact DifferentiableOn.fun_sum fun k _ =>
    ((differentiableOn_id.pow k).const_mul (zeroSideCoeff p q t k))

end QOU.QBeta.C1Analytic
