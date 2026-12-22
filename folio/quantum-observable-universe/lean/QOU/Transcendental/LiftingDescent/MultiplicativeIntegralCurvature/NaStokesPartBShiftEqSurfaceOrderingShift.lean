import QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature.IteratedPartBShiftEqNegPiSqDivThree
import QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature
import QOU.MassTheory.DilogNaStokesHolonomyOrdering
import QOU.Transcendental.MassTheory.DilogNaStokesOrdering

/-!
# `MultiplicativeIntegralCurvature`, step 5 of 5: `naStokes_partB_shift_eq_surfaceOrderingShift`

Split from `QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 naStokes_partB_shift_eq_surfaceOrderingShift
-/


namespace QOU.Torsion.MultiplicativeIntegralCurvature

open Filter Topology
open YekutieliIntegration
open QOU.Archimedean _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum _root_.DilogPartBIteratedLimit
open QOU.Archimedean.NaStokesHolonomy
open _root_.QPochhammer
open scoped BigOperators


/-- Under `NaStokesPartBOrdering x`, the shift `physicalPartB - LiTwo x` equals
`surfaceOrderingShift = -Real.pi ^ 2 / 3`. -/
theorem naStokes_partB_shift_eq_surfaceOrderingShift (x : ℝ) [nrm : NaStokesPartBOrdering x] :
    nrm.physicalPartB - LiTwo x = surfaceOrderingShift := by
  rw [naStokes_physical_partB_value x, surfaceOrderingShift_eq_neg_pi_sq_div_three]
  ring


end QOU.Torsion.MultiplicativeIntegralCurvature
