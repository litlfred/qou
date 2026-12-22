import QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature.TsumNegTwoZetaTwoEqSurfaceOrderingShift
import QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature
import QOU.MassTheory.DilogNaStokesHolonomyOrdering
import QOU.Transcendental.MassTheory.DilogNaStokesOrdering

/-!
# `MultiplicativeIntegralCurvature`, step 4 of 5: `iterated_partB_shift_eq_neg_pi_sq_div_three`

Split from `QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 iterated_partB_shift_eq_neg_pi_sq_div_three
-/


namespace QOU.Torsion.MultiplicativeIntegralCurvature

open Filter Topology
open YekutieliIntegration
open QOU.Archimedean _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum _root_.DilogPartBIteratedLimit
open QOU.Archimedean.NaStokesHolonomy
open _root_.QPochhammer
open scoped BigOperators


/-- Subtracting `LiTwo x` from the assembled W-P1 (`LiTwo x − π²/6`) and W-P2 (`π²/6`) limits
isolates the exact `−π²/3` shift (`qou-tw5z`). -/
theorem iterated_partB_shift_eq_neg_pi_sq_div_three (x : ℝ) :
    (LiTwo x - Real.pi ^ 2 / 6) - Real.pi ^ 2 / 6 - LiTwo x = -Real.pi ^ 2 / 3 := by
  ring


end QOU.Torsion.MultiplicativeIntegralCurvature
