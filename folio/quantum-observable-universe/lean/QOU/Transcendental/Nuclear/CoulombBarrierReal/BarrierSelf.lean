import QOU.Transcendental.Nuclear.CoulombBarrierReal.BarrierContinuous

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 barrier_self
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- The barrier vanishes at the turning point. -/
theorem barrier_self {b : ℝ} (hb : 0 < b) : barrier b b = 0 := by
  simp [barrier, div_self hb.ne']

end QOU.Transcendental.Nuclear.CoulombBarrierReal
