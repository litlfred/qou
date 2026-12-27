import QOU.Transcendental.Nuclear.CoulombBarrierReal.HasDerivAtBarrier

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 barrier_strictAntiOn
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

theorem barrier_strictAntiOn {b : ℝ} : StrictAntiOn (barrier b) (Icc 0 b) := by
  refine strictAntiOn_of_deriv_neg (convex_Icc 0 b) (barrier_continuous b).continuousOn ?_
  intro r hr
  rw [interior_Icc] at hr
  rw [(hasDerivAt_barrier hr.1 hr.2).deriv, neg_lt_zero, sqrt_pos, sub_pos, one_lt_div hr.1]
  exact hr.2

end QOU.Transcendental.Nuclear.CoulombBarrierReal
