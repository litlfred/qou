import QOU.Transcendental.BringsSurface.ScratchZeta5.Zeta5Reductions
import QOU.Transcendental.BringsSurface.ScratchZeta5
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

/-!
# `ScratchZeta5`, step 3 of 8: `gauss_sum_5_reduced`

Split from `QOU.Transcendental.BringsSurface.ScratchZeta5` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauss_sum_5_reduced
-/


namespace QOU.HyperellipticQuintic.ScratchZeta5


lemma gauss_sum_5_reduced : gauss_sum_5 = 1 + 2 * zeta5 + 2 * zeta5^4 := by
  dsimp [gauss_sum_5]
  rw [zeta5_reductions.1, zeta5_reductions.2]
  ring


end QOU.HyperellipticQuintic.ScratchZeta5
