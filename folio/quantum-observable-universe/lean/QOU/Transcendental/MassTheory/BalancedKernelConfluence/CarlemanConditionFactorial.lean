import QOU.Transcendental.FrechetShohat
import QOU.Transcendental.MassTheory.BorelProperTimeMomentAnalytic
import QOU.Transcendental.MassTheory.BorelProperTimeMomentAnalytic.KernelMomentsEqSchwinger

/-!
# `BalancedKernelConfluence`, step 1 of 5: `carlemanCondition_factorial`

Split from `QOU.Transcendental.MassTheory.BalancedKernelConfluence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelConfluence.lean`.

Archimedean step: T3 carlemanCondition_factorial
-/

namespace QOU.Archimedean.BalancedKernelConfluence

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **Carleman's condition holds for `{k!}`** — the general predicate of
the moment-problem infrastructure, discharged by the merged Attack-A
divergence proof (`BorelProperTimeMoment.carleman_divergence`). Nothing
is re-derived: the instantiation is definitional. -/
theorem carlemanCondition_factorial :
    CarlemanCondition fun k => (k.factorial : ℝ) :=
  QOU.Archimedean.BorelProperTimeMoment.carleman_divergence

end QOU.Archimedean.BalancedKernelConfluence
