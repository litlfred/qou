import MathlibExt.TimeSlots
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Time slots on a circle

Finitely many smooth functions `b_j` on the plane whose values along the unit circle have disjoint supports,
one after the other, and integral one (`σ_order`). They switch on the Hamiltonians of a finite list
one after the other during one turn of the circle.

Step 1 of 10 of `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots`: one archimedean step per module.

Archimedean step: T3 hasDerivAt_F
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

theorem hasDerivAt_F (n j : ℕ) (c : ℝ) : HasDerivAt (F n j) (f n j c) c :=
  ((contDiff_F n j).differentiable (by simp) c).hasFDerivAt.hasDerivAt

end MathlibExt.TimeSlots

end
