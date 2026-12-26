import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.ExistsIsUnitSeries

/-!
# `AssociatorKZ`, step 9 of 13: `isUnit_tpow`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `isUnit_tpow`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

theorem isUnit_tpow (A : R) (t : ℝ) : IsUnit (tpow A t) := by
  letI : NormedAlgebra ℚ R := NormedAlgebra.restrictScalars ℚ ℝ R
  exact NormedSpace.isUnit_exp _

end QOU.KZ.AssociatorKZ
