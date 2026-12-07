import QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal.ContinuousQfact

/-!
# `BalancedMomentConfluenceReal`, step 3 of 6: `continuousAt_balancedNormalizer`

Split from `QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedMomentConfluenceReal.lean`.

Archimedean step: T1 continuousAt_balancedNormalizer
-/

set_option autoImplicit false
namespace QOU.Archimedean.BalancedMomentConfluence

open Finset Filter Topology MeasureTheory
open QOU.Mass.QDifferenceConfluentObstruction (qint qfact)
open QOU.MathlibExt.FrechetShohat

/-- Continuity of `w ↦ balancedNormalizer w n` away from `0`. -/
theorem continuousAt_balancedNormalizer {v : ℝ} (hv : v ≠ 0) (n : ℕ) :
    ContinuousAt (fun w : ℝ => balancedNormalizer w n) v := by
  simp only [balancedNormalizer]
  exact ((continuous_pow _).continuousAt.inv₀ (pow_ne_zero _ hv)).mul
    ((continuous_qfact _).comp (continuous_pow 2)).continuousAt

end QOU.Archimedean.BalancedMomentConfluence
