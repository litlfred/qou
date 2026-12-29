import Mathlib.Analysis.SpecialFunctions.Integrability.Basic
import Mathlib.MeasureTheory.Integral.Pi
import QOU.BraidsAndKnots.NeumannFrames.AxisSqNonneg

/-!
# `continuous_axisSq`

Archimedean step: T1 continuous_axisSq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set

theorem continuous_axisSq : Continuous axisSq := ((continuous_apply 1).pow 2).add ((continuous_apply 2).pow 2)

end QOU.HyperbolicVolume.Neumann
