import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.PathLenHVseg

/-!
# `HyperbolicGeodesicZAxis`, step 20 of 25: `dH_zpt_le`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 dH_zpt_le
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **WALL-3 (upper bound / existence).** The hyperbolic distance between two
z-axis points is AT MOST `|log(b/a)|`, realised by the vertical segment. -/
theorem dH_zpt_le {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    dH (zpt a) (zpt b) ≤ ENNReal.ofReal |Real.log (b / a)| := by
  have hle := dH_le_pathLenH (admissiblePath_vseg ha hb)
  rw [pathLenH_vseg] at hle
  rwa [Real.log_div (ne_of_gt hb) (ne_of_gt ha)]

end QOU.Archimedean
