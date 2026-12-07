import QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal.ContinuousQint

/-!
# `BalancedMomentConfluenceReal`, step 2 of 6: `continuous_qfact`

Split from `QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedMomentConfluenceReal.lean`.

Archimedean step: T1 continuous_qfact
-/

set_option autoImplicit false
namespace QOU.Archimedean.BalancedMomentConfluence

open Finset Filter Topology MeasureTheory
open QOU.Mass.QDifferenceConfluentObstruction (qint qfact)
open QOU.MathlibExt.FrechetShohat

/-- Continuity of `v ↦ [m]_v!` on `ℝ`. -/
theorem continuous_qfact (m : ℕ) : Continuous fun v : ℝ => qfact v m := by
  induction m with
  | zero =>
      show Continuous fun _ : ℝ => (1 : ℝ)
      exact continuous_const
  | succ m ih =>
      show Continuous fun v : ℝ => qint v (m + 1) * qfact v m
      exact (continuous_qint (m + 1)).mul ih

end QOU.Archimedean.BalancedMomentConfluence
