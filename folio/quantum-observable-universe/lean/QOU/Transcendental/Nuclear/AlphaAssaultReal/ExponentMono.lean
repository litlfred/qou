import QOU.Transcendental.Nuclear.AlphaAssaultReal.PhaseGtOfNodes
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
Part of `QOU.Transcendental.Nuclear.AlphaAssaultReal`.

Archimedean step: T3 exponent_mono
-/

open Real Set intervalIntegral

namespace QOU.Transcendental.Nuclear.AlphaAssaultReal

/-- **Sign of any change to the barrier.** A potential that is lower everywhere gives a smaller
exponent, a higher one gives a larger exponent. So an outer nuclear attraction can only shorten the
half-life, and an angular-momentum barrier can only lengthen it. -/
theorem exponent_mono {V V' : ℝ → ℝ} {Q R M : ℝ} (hRM : R ≤ M) (hV : ContinuousOn V (Icc R M))
    (hV' : ContinuousOn V' (Icc R M)) (h : ∀ r ∈ Icc R M, V r ≤ V' r) :
    ∫ r in R..M, √(V r - Q) ≤ ∫ r in R..M, √(V' r - Q) := by
  refine integral_mono_on hRM ?_ ?_ fun r hr => sqrt_le_sqrt (by linarith [h r hr])
  · exact ((hV.sub continuousOn_const).sqrt).intervalIntegrable_of_Icc hRM
  · exact ((hV'.sub continuousOn_const).sqrt).intervalIntegrable_of_Icc hRM

end QOU.Transcendental.Nuclear.AlphaAssaultReal
