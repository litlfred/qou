import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.DHZpt

/-!
# `HyperbolicGeodesicZAxis`, step 23 of 25: `pathLenH_vseg_eq_dH`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 pathLenH_vseg_eq_dH
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **The vertical segment is a length-minimiser** between two z-axis points: its
hyperbolic length equals `dH (zpt a) (zpt b)`.  (Existence of a minimiser on the
z-axis, DERIVED — the length equality is `pathLenH_vseg` matched to `dH_zpt`.) -/
theorem pathLenH_vseg_eq_dH {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    pathLenH (vseg a b) 0 1 = dH (zpt a) (zpt b) := by
  rw [pathLenH_vseg, dH_zpt ha hb, Real.log_div (ne_of_gt hb) (ne_of_gt ha)]

end QOU.Archimedean
