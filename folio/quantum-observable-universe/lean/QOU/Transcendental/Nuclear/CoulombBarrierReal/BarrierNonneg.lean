import QOU.Transcendental.Nuclear.CoulombBarrierReal.RadiusDetermined

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 barrier_nonneg
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

theorem barrier_nonneg {b R : ℝ} (hb : 0 < b) (hR : R ∈ Icc 0 b) : 0 ≤ barrier b R := by
  rw [← barrier_self hb]
  exact barrier_strictAntiOn.antitoneOn hR (right_mem_Icc.mpr hb.le) hR.2

end QOU.Transcendental.Nuclear.CoulombBarrierReal
