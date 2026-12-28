import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.DkSmall

/-!
# The median sum of the Type-6 series: `analyticAt_dk`

A step of `Type6Median`.

Archimedean step: T2 analyticAt_dk
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem analyticAt_dk (N : ℕ) {x : ℂ} (h1 : x ≠ 1) (h2 : x ≠ -1) : AnalyticAt ℂ (dk N) x := by
  have h3 : -x ≠ 1 := fun h => h2 (by rw [← h, neg_neg])
  exact (analyticAt_geomKer N h1).sub ((analyticAt_geomKer N h3).comp_of_eq (by fun_prop) rfl)

end QOU.MassTheory.McSpiritRolenModularResurgence
