import QOU.Transcendental.BringsSurface.ScratchZeta5.Zeta5AddInv
import QOU.Transcendental.BringsSurface.ScratchZeta5
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

/-!
# `ScratchZeta5`, step 5 of 8: `cos_two_pi_fifths`

Split from `QOU.Transcendental.BringsSurface.ScratchZeta5` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_two_pi_fifths
-/


namespace QOU.HyperellipticQuintic.ScratchZeta5


lemma cos_two_pi_fifths : Real.cos (2 * Real.pi / 5) = (Real.sqrt 5 - 1) / 4 := by
  have h_double : 2 * Real.pi / 5 = 2 * (Real.pi / 5) := by ring
  rw [h_double, Real.cos_two_mul, Real.cos_pi_div_five]
  have : (((1 + Real.sqrt 5) / 4) ^ 2) = (1 + 2 * Real.sqrt 5 + 5) / 16 := by
    calc (((1 + Real.sqrt 5) / 4) ^ 2) = (1 + Real.sqrt 5) ^ 2 / 16 := by ring
      _ = (1 + 2 * Real.sqrt 5 + (Real.sqrt 5) ^ 2) / 16 := by ring
      _ = (1 + 2 * Real.sqrt 5 + 5) / 16 := by rw [Real.sq_sqrt (by positivity)]
  rw [this]
  ring


end QOU.HyperellipticQuintic.ScratchZeta5
