import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.VsegHeight

/-!
# `HyperbolicGeodesicZAxis`, step 12 of 25: `vseg_mem`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T1 vseg_mem
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

theorem vseg_mem (a b t : ℝ) : vseg a b t ∈ upperH := by
  rw [mem_upperH, vseg_height]; exact heightProfile_pos a b t

end QOU.Archimedean
