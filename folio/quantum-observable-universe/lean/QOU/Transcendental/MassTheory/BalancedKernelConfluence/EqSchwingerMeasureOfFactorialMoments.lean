import QOU.Transcendental.MassTheory.BalancedKernelConfluence.StieltjesDeterminateFactorial

/-!
# `BalancedKernelConfluence`, step 3 of 5: `eq_schwingerMeasure_of_factorial_moments`

Split from `QOU.Transcendental.MassTheory.BalancedKernelConfluence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelConfluence.lean`.

Archimedean step: T1 eq_schwingerMeasure_of_factorial_moments
-/

namespace QOU.Archimedean.BalancedKernelConfluence

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **The determinacy pin (Attack A forcing, type-carried).** Any
probability measure on `ℝ` supported on `[0,∞)` whose moments are the
keystone-forced factorials IS the unit Schwinger measure — conditional
only on the classical Carleman theorem. -/
theorem eq_schwingerMeasure_of_factorial_moments [CarlemanDeterminacyStieltjes]
    (μ : Measure ℝ) (hprob : IsProbabilityMeasure μ)
    (hm : HasStieltjesMoments μ fun k => (k.factorial : ℝ)) :
    μ = schwingerMeasure :=
  stieltjesDeterminate_factorial μ schwingerMeasure hprob inferInstance hm
    hasStieltjesMoments_schwinger

end QOU.Archimedean.BalancedKernelConfluence
