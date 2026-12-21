import QOU.Transcendental.BraidKnotOctonion.QRogersPentagonArchimedeanReal.RogersLogCorrectionEqLogSub
import BraidKnotOctonion.QRogersPentagonArchimedean
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QRogersPentagonArchimedeanReal`, step 3 of 3: `rogersLogCorrection_at_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.QRogersPentagonArchimedeanReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rogersLogCorrection_at_zero
-/


namespace QOU.BraidKnot


/-- Vanishing of `rogersLogCorrection` at the degenerate vertex `u = v = 0`. -/
theorem rogersLogCorrection_at_zero : rogersLogCorrection 0 0 = 0 :=
  rogersLogCorrectionWith_at_zero Real.log Real.log_one


end QOU.BraidKnot
