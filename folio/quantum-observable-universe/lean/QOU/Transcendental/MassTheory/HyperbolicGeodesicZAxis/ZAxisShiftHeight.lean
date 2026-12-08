import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.PathLenHVsegEqDH
import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.ZptHeight

/-!
# `HyperbolicGeodesicZAxis`, step 24 of 25: `zAxisShift_height`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T1 zAxisShift_height
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-! ### WALL-2 (partial) — one-point normalization to the z-axis

The full two-point normalization (bean `qou-0a0z`) reduces geodesic uniqueness
between two arbitrary points of `H³` to the z-axis case, and needs a boundary
inversion in addition to the boundary-similarity generators.  Its **one-point
half** is elementary and DERIVED here from WALL-1: a single point `p ∈ H³` is
carried to the z-axis point `(0,0,p_z)` by the horizontal translation by
`b = (0,0,p_z) − p` (its height is `p_z − p_z = 0`, so it is genuinely
horizontal), and that translation preserves `dH` (`dH_horizTranslation`). -/

/-- The horizontal displacement `zpt (p_z) − p` carrying `p` onto the z-axis is
horizontal (`_z = 0`). -/
theorem zAxisShift_height (p : E) : (zpt (p 2) - p) 2 = 0 := by
  rw [PiLp.sub_apply, zpt_height, sub_self]

end QOU.Archimedean
