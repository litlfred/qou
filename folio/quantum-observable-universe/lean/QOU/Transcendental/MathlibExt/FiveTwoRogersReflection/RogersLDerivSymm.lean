import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection.HasDerivAtRogersL
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoSumSubTwoLiTwoHalf

/-!
# `FiveTwoRogersReflection`, step 4 of 4: `rogersL_deriv_symm`

Split from `QOU.Transcendental.MathlibExt.FiveTwoRogersReflection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rogersL_deriv_symm
-/


namespace FiveTwoRogersReflection

open _root_.QPochhammer _root_.DilogReflection
open _root_.DilogReflection


/-- The derivative is invariant under `x ↦ 1 - x` up to sign — the symmetry that
makes `rogersL_reflection` true, stated so it is visible rather than implicit.

It needs no hypotheses at all: the first draft carried `0 < x < 1` by reflex and
the linter caught them unused. The symmetry is algebraic; only the *derivative
formula* it is applied to needs the interval. -/
theorem rogersL_deriv_symm (x : ℝ) :
    -(Real.log (1 - (1 - x)) / (1 - x) + Real.log (1 - x) / (1 - (1 - x))) / 2
      = -(Real.log (1 - x) / x + Real.log x / (1 - x)) / 2 := by
  rw [show (1 : ℝ) - (1 - x) = x by ring]
  ring


end FiveTwoRogersReflection
