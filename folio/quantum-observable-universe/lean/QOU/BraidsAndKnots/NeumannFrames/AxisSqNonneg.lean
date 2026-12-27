import Mathlib.Analysis.SpecialFunctions.Integrability.Basic
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `axisSq_nonneg`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set

/-- The square of the distance to the first axis. -/
def axisSq (y : Fin 3 → ℝ) : ℝ := y 1 ^ 2 + y 2 ^ 2

theorem axisSq_nonneg (y : Fin 3 → ℝ) : 0 ≤ axisSq y := add_nonneg (sq_nonneg _) (sq_nonneg _)

end QOU.HyperbolicVolume.Neumann
