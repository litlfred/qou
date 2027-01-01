import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.VsegMem

/-!
# `HyperbolicGeodesicZAxis`, step 13 of 25: `hasDerivAt_vseg`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 hasDerivAt_vseg
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- The derivative of the vertical segment: `γ'(t) = (0,0, f'(t))`. -/
theorem hasDerivAt_vseg (a b t : ℝ) :
    HasDerivAt (vseg a b)
      (EuclideanSpace.single 2 ((Real.log b - Real.log a) * heightProfile a b t)) t := by
  have h1 : HasDerivAt (fun s => single2CLM (heightProfile a b s))
      (single2CLM ((Real.log b - Real.log a) * heightProfile a b t)) t :=
    single2CLM.hasFDerivAt.comp_hasDerivAt t (hasDerivAt_heightProfile a b t)
  first | exact h1 | simpa [vseg, Function.comp_def] using h1 | (convert h1 using 2 <;> simp [vseg, Function.comp_def])

end QOU.Archimedean
