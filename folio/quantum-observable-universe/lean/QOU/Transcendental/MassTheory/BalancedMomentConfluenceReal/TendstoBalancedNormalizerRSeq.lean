import QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal.TendstoBalancedNormalizerR

/-!
# `BalancedMomentConfluenceReal`, step 5 of 6: `tendsto_balancedNormalizerR_seq`

Split from `QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedMomentConfluenceReal.lean`.

Archimedean step: T2 tendsto_balancedNormalizerR_seq
-/

set_option autoImplicit false
namespace QOU.Archimedean.BalancedMomentConfluence

open Finset Filter Topology MeasureTheory
open QOU.Mass.QDifferenceConfluentObstruction (qint qfact)
open QOU.MathlibExt.FrechetShohat

/-- Sequence form of the confluence: along any `qs → 1`,
`N^bal_{qs j}(n) → (n−1)!`. -/
theorem tendsto_balancedNormalizerR_seq {qs : ℕ → ℝ}
    (hqs : Tendsto qs atTop (𝓝 1)) (n : ℕ) :
    Tendsto (fun j => balancedNormalizerR (qs j) n) atTop
      (𝓝 ((n - 1).factorial : ℝ)) :=
  (tendsto_balancedNormalizerR n).comp hqs

end QOU.Archimedean.BalancedMomentConfluence
