import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.DHZptGe

/-!
# `HyperbolicGeodesicZAxis`, step 22 of 25: `dH_zpt`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 dH_zpt
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **WALL-3 (exact z-axis distance).** `dH (0,0,a) (0,0,b) = |log(b/a)|`, from the
upper bound (`dH_zpt_le`, the vertical segment realises it) and the lower bound
(`dH_zpt_ge`, the FTC vertical log-drop).  The 1-D core of geodesic uniqueness:
the vertical segment is a genuine length-minimiser between z-axis points. -/
theorem dH_zpt {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    dH (zpt a) (zpt b) = ENNReal.ofReal |Real.log (b / a)| :=
  le_antisymm (dH_zpt_le ha hb) (dH_zpt_ge ha hb)

end QOU.Archimedean
