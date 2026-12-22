import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.EqOnMulOfIsUnit

/-!
# `AssociatorKZ`, step 7 of 13: `series_zero`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `series_zero`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem series_zero (H : ℕ → R) : series H 0 = H 0 := by
  unfold series
  rw [tsum_eq_single 0 fun k hk => by rw [zero_pow hk, zero_smul]]
  simp

end QOU.KZ.AssociatorKZ
