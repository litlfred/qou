import QOU.Transcendental.BringsSurface.ScratchZeta5
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

/-!
# `ScratchZeta5`, step 2 of 8: `zeta5_reductions`

Split from `QOU.Transcendental.BringsSurface.ScratchZeta5` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zeta5_reductions
-/


namespace QOU.HyperellipticQuintic.ScratchZeta5


lemma zeta5_reductions : zeta5 ^ 9 = zeta5 ^ 4 ∧ zeta5 ^ 16 = zeta5 := by
  have h1 : zeta5 ^ 9 = zeta5 ^ 5 * zeta5 ^ 4 := by ring
  have h2 : zeta5 ^ 16 = (zeta5 ^ 5) ^ 3 * zeta5 := by ring
  rw [h1, h2, zeta5_pow_five]
  constructor <;> ring


end QOU.HyperellipticQuintic.ScratchZeta5
