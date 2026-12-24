import QOU.Transcendental.Nuclear.FiveTwoLevelSevenAssembly
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.ReDVdyMulEqZeroOfReal
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge.CorrSumEqNegPiSq
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ExtendEqReCRogersL
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum

/-!
# `FiveTwoLevelSevenAssembly`, step 2 of 3: `re_deformedV_neg_one`

Split from `QOU.Transcendental.Nuclear.FiveTwoLevelSevenAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_deformedV_neg_one
-/


namespace QOU.QBeta.FiveTwoLevelSevenAssembly

open QOU.MathlibExt QOU.QBeta.FiveTwoDeformedSaddle
open QOU.QBeta.FiveTwoExtendIdentification
open FiveTwoRogersExtend FiveTwoRogersReflection
open FiveTwoAbelFiveTerm


/-- The real part of the split — `corr` is by definition the real part of the
bracket above. -/
theorem re_deformedV_neg_one (y : ℝ) :
    (deformedV (-1, ((y : ℝ) : ℂ))).re
      = 2 * (cRogersL (-((y : ℝ) : ℂ))).re + (cRogersL ((y : ℝ) : ℂ)).re + corr y := by
  rw [deformedV_neg_one_eq, corr]
  simp only [Complex.add_re, Complex.sub_re]
  ring


end QOU.QBeta.FiveTwoLevelSevenAssembly
