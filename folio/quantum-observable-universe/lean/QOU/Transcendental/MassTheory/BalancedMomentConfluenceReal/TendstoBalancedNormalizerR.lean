import QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal.ContinuousAtBalancedNormalizer

/-!
# `BalancedMomentConfluenceReal`, step 4 of 6: `tendsto_balancedNormalizerR`

Split from `QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedMomentConfluenceReal.lean`.

Archimedean step: T2 tendsto_balancedNormalizerR
-/

set_option autoImplicit false
namespace QOU.Archimedean.BalancedMomentConfluence

open Finset Filter Topology MeasureTheory
open QOU.Mass.QDifferenceConfluentObstruction (qint qfact)
open QOU.MathlibExt.FrechetShohat

/-- **The per-`n` balanced moment confluence:** `N^bal_q(n) → (n−1)!` as `q → 1`. -/
theorem tendsto_balancedNormalizerR (n : ℕ) :
    Tendsto (fun q : ℝ => balancedNormalizerR q n) (𝓝 1)
      (𝓝 ((n - 1).factorial : ℝ)) := by
  have h : ContinuousAt (fun q : ℝ => balancedNormalizerR q n) 1 := by
    have h2 : ContinuousAt (fun v : ℝ => balancedNormalizer v n) (Real.sqrt 1) := by
      rw [Real.sqrt_one]
      exact continuousAt_balancedNormalizer one_ne_zero n
    exact h2.comp Real.continuous_sqrt.continuousAt
  have hval : balancedNormalizerR (1 : ℝ) n = ((n - 1).factorial : ℝ) := by
    simp [balancedNormalizerR, Real.sqrt_one]
  simpa [hval] using h.tendsto

end QOU.Archimedean.BalancedMomentConfluence
