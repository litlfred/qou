import QOU.Transcendental.MassTheory.TotallyGeodesicFaces
import QOU.Transcendental.MassTheory.TotallyGeodesicFaces.HemisphereIsTotallyGeodesic
import QOU.Transcendental.MassTheory.HyperbolicGeodesicUniqueness
import QOU.Transcendental.MassTheory.HyperbolicGeodesicUniqueness.HypMinimizerUniquePointwise

/-!
# `TotallyGeodesicUnconditional`, step 1 of 2: `verticalPlane_isTotallyGeodesic_uncond`

Split from `QOU.Transcendental.MassTheory.TotallyGeodesicUnconditional` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TotallyGeodesicUnconditional.lean`.

Archimedean step: T1 verticalPlane_isTotallyGeodesic_uncond
-/

namespace QOU.Archimedean

/-- **The T2 geodesic-uniqueness conjecture, promoted to a global instance.**

`HypMinimizerUnique` is no longer open: `hypMinimizerUnique_derived` is a genuine,
machine-verified derivation from WALL-2 + WALL-4. Registering it as an `instance`
makes every `[HypMinimizerUnique]`-conditional theorem in the corpus
unconditional. It is a `Prop` class (proof-irrelevant), so this introduces no
diamond. -/
instance instHypMinimizerUnique : HypMinimizerUnique := hypMinimizerUnique_derived

/-- **The corpus vertical plane is totally geodesic — UNCONDITIONALLY.**

The exact vertical faces the ideal tetrahedron intersects (`verticalPlaneE n d`,
any unit base normal `n`, any offset `d`) are totally geodesic, with no remaining
hypothesis: the `[HypMinimizerUnique]` of `verticalPlane_isTotallyGeodesic` is now
discharged by `instHypMinimizerUnique`. -/
theorem verticalPlane_isTotallyGeodesic_uncond {n : ℝ × ℝ}
    (hn : n.1 ^ 2 + n.2 ^ 2 = 1) (d : ℝ) :
    IsTotallyGeodesic (verticalPlaneE n d) :=
  verticalPlane_isTotallyGeodesic hn d

end QOU.Archimedean
