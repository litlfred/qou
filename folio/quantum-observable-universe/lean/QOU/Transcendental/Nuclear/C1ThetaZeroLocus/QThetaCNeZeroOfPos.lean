import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaPosOfPos
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 5 of 14: `qThetaC_ne_zero_of_pos`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_ne_zero_of_pos
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- `θ_P` is nonzero at every positive real, read in `ℂ`. -/
theorem qThetaC_ne_zero_of_pos (P w : ℝ) (hP : 1 < P) (hw : 0 < w) :
    qThetaC P (w : ℂ) ≠ 0 := by
  rw [qThetaC_ofReal]
  exact_mod_cast (qTheta_pos_of_pos P w hP hw).ne'

end QOU.QBeta.C1Poles
