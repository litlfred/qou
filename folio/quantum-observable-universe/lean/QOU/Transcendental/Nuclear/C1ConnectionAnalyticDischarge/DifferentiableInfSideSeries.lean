import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.AnalyticOnNhdZeroSideSeries

/-!
# `C1ConnectionAnalyticDischarge`, step 8 of 33: `differentiable_infSideSeries`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 differentiable_infSideSeries
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **Entirety of the `∞`-side series `H_T` on all of `ℂ`.** -/
theorem differentiable_infSideSeries (p T : ℂ) (hp : 1 < ‖p‖) (hp2 : p ^ 2 ≠ 1) :
    Differentiable ℂ (infSideSeries p T) := by
  rw [← differentiableOn_univ]
  have hloc : TendstoLocallyUniformlyOn
      (fun (s : Finset ℕ) (u : ℂ) => ∑ k ∈ s, infSideCoeff p T k * u ^ k)
      (infSideSeries p T) atTop Set.univ := by
    rw [tendstoLocallyUniformlyOn_iff_forall_isCompact isOpen_univ]
    intro K _ hKcomp
    obtain ⟨R, hRsub⟩ := hKcomp.isBounded.subset_closedBall (0 : ℂ)
    set R' : ℝ := max R 1 with hR'def
    have hR'0 : 0 ≤ R' := by positivity
    have hsum : Summable (fun k : ℕ => ‖infSideCoeff p T k * (R' : ℂ) ^ k‖) :=
      (summable_infSideCoeff p T hp hp2 (R' : ℂ)).norm
    exact tendstoUniformlyOn_tsum hsum fun k u huK => by
      have huR : ‖u‖ ≤ R' := le_trans (by simpa [mem_closedBall, dist_zero_right] using hRsub huK)
        (le_max_left R 1)
      rw [norm_mul, norm_pow, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg hR'0]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg u) huR k) (norm_nonneg _)
  refine hloc.differentiableOn (Eventually.of_forall fun s => ?_) isOpen_univ
  exact DifferentiableOn.fun_sum fun k _ =>
    ((differentiableOn_id.pow k).const_mul (infSideCoeff p T k))

end QOU.QBeta.C1Analytic
