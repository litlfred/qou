import QOU.Transcendental.BraidsAndKnots.KZEdge.SmulCseriesMx

/-!
# `KZEdge`, step 5 of 13: `hMb`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 hMb
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Sol
variable (E A B : R) (hE : NonResonant E)

omit [CompleteSpace R] in
theorem hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖Mt A B j s‖ ≤ (‖A‖ + ‖B‖) * (11 / 10) ^ j :=
  fun j _ _ hs => norm_Mt_le A B j hs

end Sol
end QOU.KZ.KZEdge
