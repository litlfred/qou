import QOU.Transcendental.Nuclear.CoulombBarrierReal.EnergyIntegral

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 barrier_scale
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- Lengths scale out. -/
theorem barrier_scale {t : ℝ} (ht : 0 < t) (b R : ℝ) : barrier (t * b) (t * R) = t * barrier b R := by
  unfold barrier
  rw [mul_div_mul_left _ _ ht.ne', show t * R * (t * b - t * R) = t ^ 2 * (R * (b - R)) by ring,
    sqrt_mul (sq_nonneg t), sqrt_sq ht.le]
  ring

end QOU.Transcendental.Nuclear.CoulombBarrierReal
