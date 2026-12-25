import QOU.Transcendental.MassTheory.HyperbolicMetric
import QOU.Transcendental.MassTheory.HyperbolicMetric.DHEqZeroHeight
import QOU.Transcendental.MassTheory.HyperbolicIsometryAffine
import QOU.Transcendental.MassTheory.HyperbolicIsometryAffine.DHHorizTranslation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `HyperbolicGeodesicZAxis`, step 1 of 25: `single2CLM_apply`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T1 single2CLM_apply
-/

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **`single 2` as a continuous linear map** `ℝ →L[ℝ] E` — the injection of the
height coordinate into `H³`'s carrier, used to differentiate z-axis paths. -/
noncomputable def single2CLM : ℝ →L[ℝ] E :=
  ((WithLp.linearEquiv 2 ℝ (Fin 3 → ℝ)).symm.toLinearMap.comp
    (LinearMap.single ℝ (fun _ : Fin 3 => ℝ) 2)).toContinuousLinearMap

@[simp] theorem single2CLM_apply (c : ℝ) : single2CLM c = EuclideanSpace.single 2 c := rfl

end QOU.Archimedean
