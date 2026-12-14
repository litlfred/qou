import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.ZptHeight

/-!
# `HyperbolicGeodesicZAxis`, step 3 of 25: `zpt_mem`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 zpt_mem
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

theorem zpt_mem {a : ℝ} (ha : 0 < a) : zpt a ∈ upperH := by
  rw [mem_upperH, zpt_height]; exact ha

end QOU.Archimedean
