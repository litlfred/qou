import QOU.Nuclear.CoulombBarrierArc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 barrier_continuous
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- Closed form of the barrier integral: an arc minus a chord. -/
noncomputable def barrier (b R : ℝ) : ℝ := b * arccos (√(R / b)) - √(R * (b - R))

theorem barrier_continuous (b : ℝ) : Continuous (barrier b) := by
  unfold barrier; fun_prop

end QOU.Transcendental.Nuclear.CoulombBarrierReal
