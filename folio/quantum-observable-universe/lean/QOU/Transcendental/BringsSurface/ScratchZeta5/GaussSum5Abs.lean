import QOU.Transcendental.BringsSurface.ScratchZeta5.GaussSum5Eval
import QOU.Transcendental.BringsSurface.ScratchZeta5
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

/-!
# `ScratchZeta5`, step 7 of 8: `gauss_sum_5_abs`

Split from `QOU.Transcendental.BringsSurface.ScratchZeta5` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauss_sum_5_abs
-/


namespace QOU.HyperellipticQuintic.ScratchZeta5


lemma gauss_sum_5_abs : norm gauss_sum_5 = Real.sqrt 5 := by
  rw [gauss_sum_5_eval]
  exact Complex.norm_of_nonneg (Real.sqrt_nonneg 5)


end QOU.HyperellipticQuintic.ScratchZeta5
