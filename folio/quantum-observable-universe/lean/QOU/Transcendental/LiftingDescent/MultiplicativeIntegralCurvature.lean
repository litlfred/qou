import QOU.MassTheory.DilogNaStokesHolonomyOrdering
import QOU.Transcendental.MassTheory.DilogNaStokesOrdering
import QOU.Core.MultiplicativeIntegralCurvature

/-!
# Yekutieli Multiplicative Integral Iterated Refinement Order & Surface-Ordering Shift (`qou-zbcj`, `qou-tw5z`): the archimedean step

The algebraic part of this module lives in `QOU.Core.MultiplicativeIntegralCurvature` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `surfaceOrderingShift_eq_neg_pi_sq_div_three` (kept with it, because their statements or proofs are analytic or use it: `surfaceOrderingShift`, `hasSum_neg_two_zeta_two`, `tsum_neg_two_zeta_two_eq_surfaceOrderingShift`, `iterated_partB_shift_eq_neg_pi_sq_div_three`, `naStokes_partB_shift_eq_surfaceOrderingShift`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 surfaceOrderingShift_eq_neg_pi_sq_div_three
-/

namespace QOU.Torsion.MultiplicativeIntegralCurvature

open Filter Topology
open YekutieliIntegration
open QOU.Archimedean _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum _root_.DilogPartBIteratedLimit
open QOU.Archimedean.NaStokesHolonomy
open _root_.QPochhammer
open scoped BigOperators

/-- The combined Part-B shift `−(π²/6) − (π²/6)` arising from the W-P1 outer cusp limit
(`−π²/6`) and the W-P2 Dedekind-eta / Euler tail (`−π²/6`). -/
noncomputable def surfaceOrderingShift : ℝ :=
  -(Real.pi ^ 2 / 6) - (Real.pi ^ 2 / 6)

/-- **`surfaceOrderingShift` equals `−π²/3` (`qou-tw5z`).** -/
theorem surfaceOrderingShift_eq_neg_pi_sq_div_three :
    surfaceOrderingShift = -Real.pi ^ 2 / 3 := by
  unfold surfaceOrderingShift
  have h : -(Real.pi ^ 2 / 6) - (Real.pi ^ 2 / 6) = -2 * (Real.pi ^ 2 / 6) := by ring
  rw [h]
  ring

/-- **Basel / dilogarithmic series representation of `−π²/3` (`qou-tw5z`)**:
`∑_{n ≥ 1} -2 / n² = -2 ζ(2) = -π²/3`. -/
theorem hasSum_neg_two_zeta_two :
    HasSum (fun n : ℕ => -2 * (1 / (n : ℝ) ^ 2)) (-Real.pi ^ 2 / 3) := by
  have h := hasSum_zeta_two.mul_left (-2 : ℝ)
  have heq : -2 * (Real.pi ^ 2 / 6) = -Real.pi ^ 2 / 3 := by ring
  rwa [heq] at h

/-- **`tsum` form of `-2 ζ(2) = -π²/3 = surfaceOrderingShift`.** -/
theorem tsum_neg_two_zeta_two_eq_surfaceOrderingShift :
    (∑' n : ℕ, -2 * (1 / (n : ℝ) ^ 2)) = -Real.pi ^ 2 / 3 :=
  hasSum_neg_two_zeta_two.tsum_eq

/-- Subtracting `LiTwo x` from the assembled W-P1 (`LiTwo x − π²/6`) and W-P2 (`π²/6`) limits
isolates the exact `−π²/3` shift (`qou-tw5z`). -/
theorem iterated_partB_shift_eq_neg_pi_sq_div_three (x : ℝ) :
    (LiTwo x - Real.pi ^ 2 / 6) - Real.pi ^ 2 / 6 - LiTwo x = -Real.pi ^ 2 / 3 := by
  ring

/-- Under `NaStokesPartBOrdering x`, the shift `physicalPartB - LiTwo x` equals
`surfaceOrderingShift = -Real.pi ^ 2 / 3`. -/
theorem naStokes_partB_shift_eq_surfaceOrderingShift (x : ℝ) [nrm : NaStokesPartBOrdering x] :
    nrm.physicalPartB - LiTwo x = surfaceOrderingShift := by
  rw [naStokes_physical_partB_value x, surfaceOrderingShift_eq_neg_pi_sq_div_three]
  ring

end QOU.Torsion.MultiplicativeIntegralCurvature
