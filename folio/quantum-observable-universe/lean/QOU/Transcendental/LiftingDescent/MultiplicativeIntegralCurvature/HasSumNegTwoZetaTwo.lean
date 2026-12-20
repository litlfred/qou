import QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature
import QOU.MassTheory.DilogNaStokesHolonomyOrdering
import QOU.Transcendental.MassTheory.DilogNaStokesOrdering

/-!
# `MultiplicativeIntegralCurvature`, step 2 of 5: `hasSum_neg_two_zeta_two`

Split from `QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_neg_two_zeta_two
-/


namespace QOU.Torsion.MultiplicativeIntegralCurvature

open Filter Topology
open YekutieliIntegration
open QOU.Archimedean _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum _root_.DilogPartBIteratedLimit
open QOU.Archimedean.NaStokesHolonomy
open _root_.QPochhammer
open scoped BigOperators


/-- **Basel / dilogarithmic series representation of `−π²/3` (`qou-tw5z`)**:
`∑_{n ≥ 1} -2 / n² = -2 ζ(2) = -π²/3`. -/
theorem hasSum_neg_two_zeta_two :
    HasSum (fun n : ℕ => -2 * (1 / (n : ℝ) ^ 2)) (-Real.pi ^ 2 / 3) := by
  have h := hasSum_zeta_two.mul_left (-2 : ℝ)
  have heq : -2 * (Real.pi ^ 2 / 6) = -Real.pi ^ 2 / 3 := by ring
  rwa [heq] at h


end QOU.Torsion.MultiplicativeIntegralCurvature
