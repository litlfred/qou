import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.AdmissiblePathVseg

/-!
# `HyperbolicGeodesicZAxis`, step 19 of 25: `pathLenH_vseg`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T1 pathLenH_vseg
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **The vertical segment's hyperbolic length is exactly `|log b − log a|`.**  The
integrand is the constant speed `|log b − log a|`, and `volume (Icc 0 1) = 1`. -/
theorem pathLenH_vseg (a b : ℝ) :
    pathLenH (vseg a b) 0 1 = ENNReal.ofReal |Real.log b - Real.log a| := by
  unfold pathLenH
  have hcongr : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      ENNReal.ofReal (‖deriv (vseg a b) t‖ / (vseg a b t) 2)
        = ENNReal.ofReal |Real.log b - Real.log a| := by
    intro t _; rw [hypSpeed_vseg_eq]
  rw [setLIntegral_congr_fun measurableSet_Icc hcongr, setLIntegral_const]
  rw [Real.volume_Icc, sub_zero, ENNReal.ofReal_one, mul_one]

end QOU.Archimedean
