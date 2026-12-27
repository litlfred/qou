import QOU.Transcendental.Nuclear.CoulombBarrierReal.NeededRadiusGt

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 transmission_continuous
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- Transmission through the barrier that starts at `ρ + a`: surface at `ρ`, α radius `a`. -/
noncomputable def transmission (c b a ρ : ℝ) : ℝ := exp (-(c * barrier b (ρ + a)))

theorem transmission_continuous (c b a : ℝ) : Continuous (transmission c b a) := by
  unfold transmission
  exact (continuous_const.mul
    ((barrier_continuous b).comp (continuous_id.add continuous_const))).neg.rexp

end QOU.Transcendental.Nuclear.CoulombBarrierReal
