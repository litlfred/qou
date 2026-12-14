import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.HasDerivAtHeightProfile

/-!
# `HyperbolicGeodesicZAxis`, step 9 of 25: `vseg_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 vseg_zero
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **The vertical z-axis segment** `γ(t) = (0,0, f(t))` from `(0,0,a)` to
`(0,0,b)`. -/
noncomputable def vseg (a b t : ℝ) : E := EuclideanSpace.single 2 (heightProfile a b t)

@[simp] theorem vseg_zero {a b : ℝ} (ha : 0 < a) : vseg a b 0 = zpt a := by
  simp [vseg, zpt, heightProfile_zero ha]

end QOU.Archimedean
