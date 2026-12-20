import Mathlib.Tactic.Ring

/-!
# Stage `T2`: integer arithmetic of the sl₂ twist defect (moved out of `T0TwistJetOrders`)

Pure `ℤ` ring arithmetic, so it lives in the `T2` zone; the ring-free categorical lemmas stay in `T0`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2Sl2DefectArithmetic

/-- Integer spin data: with `a = 2 j₁`, `b = 2 j₂` and Casimir exponent `c(m) = m (m+2) / 2`, the
twist defect on the top Clebsch–Gordan component `m = a + b` is `a b` (`= 4 j₁ j₂`). Doubled to
avoid halves. -/
theorem sl2_defect_top (a b : ℤ) :
    (a + b) * (a + b + 2) - a * (a + 2) - b * (b + 2) = 2 * (a * b) := by ring

/-- On the bottom component `m = a - b` the defect is `-b (a + 2)` (doubled: `-2 b (a+2)`). -/
theorem sl2_defect_bottom (a b : ℤ) :
    (a - b) * (a - b + 2) - a * (a + 2) - b * (b + 2) = -2 * (b * (a + 2)) := by ring

end QOU.PreTranscription.T2Sl2DefectArithmetic
