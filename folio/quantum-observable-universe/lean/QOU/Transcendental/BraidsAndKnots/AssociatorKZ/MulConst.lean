import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.IsKZSolGX

/-!
# `AssociatorKZ`, step 3 of 13: `IsKZSol.mul_const`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `IsKZSol.mul_const`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem IsKZSol.mul_const {A B : R} {G : ℝ → R} (hG : IsKZSol A B G) (c : R) :
    IsKZSol A B (fun t => G t * c) :=
  fun t ht => by simpa [mul_assoc] using (hG t ht).mul_const c

end QOU.KZ.AssociatorKZ
