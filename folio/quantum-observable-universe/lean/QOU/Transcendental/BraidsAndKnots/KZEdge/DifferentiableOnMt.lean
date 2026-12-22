import QOU.Transcendental.BraidsAndKnots.KZEdge.NormOneSubLe

/-!
# `KZEdge`, step 2 of 13: `differentiableOn_Mt`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 differentiableOn_Mt
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem differentiableOn_Mt (A B : R) (j : ℕ) : DifferentiableOn ℂ (Mt A B j) U := by
  intro s _
  exact ((differentiableAt_const _).add
    ((((differentiableAt_const _).sub differentiableAt_id).pow j).smul_const B)).differentiableWithinAt

end QOU.KZ.KZEdge
