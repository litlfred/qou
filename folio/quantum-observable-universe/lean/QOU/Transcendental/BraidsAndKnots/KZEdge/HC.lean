import QOU.Transcendental.BraidsAndKnots.KZEdge.HMb

/-!
# `KZEdge`, step 6 of 13: `hC`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 hC
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Sol
variable (E A B : R) (hE : NonResonant E)

omit [NormedAlgebra ℂ R] [CompleteSpace R] in
theorem hC : (0 : ℝ) ≤ ‖A‖ + ‖B‖ := by positivity

end Sol
end QOU.KZ.KZEdge
