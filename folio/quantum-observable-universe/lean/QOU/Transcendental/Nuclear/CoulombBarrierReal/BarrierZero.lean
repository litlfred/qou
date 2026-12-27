import QOU.Transcendental.Nuclear.CoulombBarrierReal.BarrierSelf

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 barrier_zero
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- From the origin the integral is `πb/2`. -/
theorem barrier_zero (b : ℝ) : barrier b 0 = π * b / 2 := by
  simp [barrier]; ring

end QOU.Transcendental.Nuclear.CoulombBarrierReal
