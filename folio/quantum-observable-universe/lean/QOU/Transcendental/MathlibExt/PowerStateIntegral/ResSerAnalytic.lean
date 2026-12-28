import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerMajorant

/-!
# The series of residues is holomorphic near `z = 1`

One step of `PowerStateIntegral.lean`.

A locally uniform limit of holomorphic functions is holomorphic.

Archimedean step: T3 resSer_analyticAt
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The series is analytic at `z = 1`. -/
theorem resSer_analyticAt {a : ℕ} (ha : a ≠ 0) {q : ℂ} (hq : ‖q‖ < 1) (X : ℂ) : AnalyticAt ℂ (resSer a q X) 1 := by
  obtain ⟨r, r0, nz, maj⟩ := resSer_majorant ha hq
  obtain ⟨u, hu, hb⟩ := maj ‖X‖
  refine DifferentiableOn.analyticAt (s := Metric.ball 1 r) ?_ (Metric.ball_mem_nhds _ r0)
  refine differentiableOn_tsum_of_summable_norm hu (fun m => ?_) Metric.isOpen_ball
    fun m z hz => hb q X z le_rfl le_rfl hz m
  refine DifferentiableOn.const_mul ?_ _
  unfold resCoef
  refine DifferentiableOn.fun_finset_prod fun j _ => ?_
  exact DifferentiableOn.div (by fun_prop) (by fun_prop) fun z hz => pow_ne_zero 3 (nz q le_rfl z hz j)

end Complex.Faddeev
