import QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature.HasSumNegTwoZetaTwo
import QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature
import QOU.MassTheory.DilogNaStokesHolonomyOrdering
import QOU.Transcendental.MassTheory.DilogNaStokesOrdering

/-!
# `MultiplicativeIntegralCurvature`, step 3 of 5: `tsum_neg_two_zeta_two_eq_surfaceOrderingShift`

Split from `QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tsum_neg_two_zeta_two_eq_surfaceOrderingShift
-/


namespace QOU.Torsion.MultiplicativeIntegralCurvature

open Filter Topology
open YekutieliIntegration
open QOU.Archimedean _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum _root_.DilogPartBIteratedLimit
open QOU.Archimedean.NaStokesHolonomy
open _root_.QPochhammer
open scoped BigOperators


/-- **`tsum` form of `-2 ζ(2) = -π²/3 = surfaceOrderingShift`.** -/
theorem tsum_neg_two_zeta_two_eq_surfaceOrderingShift :
    (∑' n : ℕ, -2 * (1 / (n : ℝ) ^ 2)) = -Real.pi ^ 2 / 3 :=
  hasSum_neg_two_zeta_two.tsum_eq


end QOU.Torsion.MultiplicativeIntegralCurvature
