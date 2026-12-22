import QOU.Transcendental.BringsSurface.ScratchZeta5.CosTwoPiFifths
import QOU.Transcendental.BringsSurface.ScratchZeta5
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

/-!
# `ScratchZeta5`, step 6 of 8: `gauss_sum_5_eval`

Split from `QOU.Transcendental.BringsSurface.ScratchZeta5` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauss_sum_5_eval
-/


namespace QOU.HyperellipticQuintic.ScratchZeta5


lemma gauss_sum_5_eval : gauss_sum_5 = (Real.sqrt 5 : ℂ) := by
  rw [gauss_sum_5_reduced]
  have : 1 + 2 * zeta5 + 2 * zeta5 ^ 4 = 1 + 2 * (zeta5 + zeta5 ^ 4) := by ring
  rw [this, zeta5_add_inv, cos_two_pi_fifths]
  push_cast
  ring


end QOU.HyperellipticQuintic.ScratchZeta5
