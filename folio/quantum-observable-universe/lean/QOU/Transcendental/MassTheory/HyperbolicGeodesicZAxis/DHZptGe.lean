import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.DHZptLe

/-!
# `HyperbolicGeodesicZAxis`, step 21 of 25: `dH_zpt_ge`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 dH_zpt_ge
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **WALL-3 (lower bound).** Every admissible path between two z-axis points has
hyperbolic length at least `|log(b/a)|`, so the distance is bounded below by it.
DERIVED by specialising the unconditional vertical log-drop bound
`dH_ge_logHeight` to the z-axis points, whose heights are exactly `a` and `b`. -/
theorem dH_zpt_ge {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ENNReal.ofReal |Real.log (b / a)| ≤ dH (zpt a) (zpt b) := by
  have h := dH_ge_logHeight (zpt a) (zpt b)
  rw [zpt_height, zpt_height] at h
  rwa [Real.log_div (ne_of_gt hb) (ne_of_gt ha)]

end QOU.Archimedean
