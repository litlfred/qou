import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.PhiKZSpec

/-!
# `AssociatorKZ`, step 12 of 13: `G₁_eq_G₀`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `G₁_eq_G₀`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem G₁_eq_G₀ (B : R) (H : ℕ → R) (t : ℝ) : G₁ B H t = G₀ B H (1 - t) := rfl

end QOU.KZ.AssociatorKZ
