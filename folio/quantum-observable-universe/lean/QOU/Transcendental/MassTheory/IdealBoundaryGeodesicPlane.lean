/-
# File A1 — geodesic planes of `H³` through boundary points, keyed on `∂H³ = ℂ ∪ {∞}`.

This is the FROM-THE-VERTICES foundation for making the ideal tetrahedron a genuine
independent object (beans `qou-idvt`, `qou-473l`).  The design rule is
non-negotiable: **a face is defined from the ideal vertices, and the chord data is
DERIVED from it — never the reverse.**  So here a boundary point is an element of
the one-point compactification `∂H³ = OnePoint (ℝ × ℝ)` (the plane `z = 0` plus the
far point `∞`), and `geodesicPlaneThrough a b c` builds the totally-geodesic plane
of `H³` spanned by three boundary points — with NO reference to `chordHalfplane` /
`inscribedTriangle`.  File A2 then DERIVES the chords from these vertex-defined
faces, and File A3 proves the resulting ideal tetrahedron equals the chimney.

## The residual cited fact (now narrowed — see status update)

-- Ref: [thurston1978] Ch. 2 §2.3 p. 10 ("a hyperbolic two-plane is a Euclidean
--   sphere orthogonal to [the boundary]") / [ratcliffe] §4.6–4.7 / [benedetti-petronio] §A —
--   in the upper half-space model the totally-geodesic planes ARE the vertical
--   Euclidean planes (perpendicular to `∂H³`) and the Euclidean hemispheres
--   centred on `∂H³`.  This file ADOPTS the concrete model to define the faces.
--
-- **Status update (T2 metric backfill, drained to the corpus faces).**  The two
--   adoptions this comment used to lean on alongside — `HyperbolicVolume.hypVolume
--   := dx dy dz / z³` and `hypAngle` — are joined by a genuinely DERIVED distance
--   `dH` (`QOU.Archimedean.HyperbolicMetric`, an infimum of hyperbolic path
--   lengths), and the vertical-plane / hemisphere totally-geodesic property is now
--   PROVED sorry-free, conditional on a single named conjecture, for the CONCRETE
--   corpus faces themselves — `verticalPlane n d` (any unit normal, any offset) and
--   `hemisphere R` — in `QOU.Archimedean.TotallyGeodesicFaces`
--   (`verticalPlane_isTotallyGeodesic`, `hemisphere_isTotallyGeodesic`), which feeds
--   the DERIVED boundary isometries into `HyperbolicGeodesic.fixedSet_isTotallyGeodesic`.
--   `verticalPlaneThrough b c` is such a vertical plane, so the geodesic-ness of the
--   faces cut here is drained (modulo the one wall).  What remains cited/open is now
--   ONLY geodesic existence + uniqueness in `H³` (`HypMinimizerUnique`, bean
--   `qou-r111`); the *concrete-model* definitions here still carry no `axiom` and no
--   `sorry`.

## What is defined here

* `BdryPoint := OnePoint (ℝ × ℝ)` — a boundary point of `H³`; `∞` is the far point.
* `sarea u v w` — twice the signed area of the Euclidean triangle `(u,v,w)`; the
  building block of both the vertical-plane equation and its oriented half-space.
* `verticalPlaneThrough b c` — the vertical plane over the Euclidean line through
  the finite points `b, c`; this IS `geodesicPlaneThrough ∞ b c`.
* `geodesicPlaneThrough a b c` — the geodesic plane through three boundary points:
  a vertical plane when one argument is `∞`, and (for the Milnor-normalized target)
  the **unit hemisphere** when all three are finite.  The GENERAL finite-triple case
  is the circumscribed hemisphere of the three points; that general circumhemisphere
  is DEFERRED (a `TODO` below, NOT a `sorry`) because it is not needed for the
  normalized target, where the three finite vertices lie on the unit circle and
  their circumcircle is therefore the unit circle.

Archimedean (ℝ): coordinates, `Real.sqrt` via `hemisphere` — §7c.

  -- Ref: [milnor1982] Appendix (Milnor's normalized position: one face on the unit
  --   hemisphere, opposite vertex at `∞`)
  -- Ref: [thurston1978] Ch. 7 ; [ratcliffe] §4.6–4.7
  -- Ref: [leitner2026] beans qou-idvt (T2), qou-473l (T2 vertex-independence)
-/

import QOU.Transcendental.MassTheory.GeodesicFaceH3
import QOU.Transcendental.MassTheory.GeodesicFaceH3.NormHemisphereNormal
import Mathlib.Topology.Compactification.OnePoint.Basic
import QOU.Core.SignedAreaVerticalPlane

namespace QOU.Archimedean

open scoped OnePoint

/-- **A boundary point of `H³`.**  `∂H³` is the plane `z = 0` (identified with
`ℝ × ℝ`, i.e. `ℂ`) together with the single far point `∞` — its one-point
compactification.  The four ideal vertices of an ideal tetrahedron are four
`BdryPoint`s. -/
abbrev BdryPoint := OnePoint (ℝ × ℝ)

/-! ### Signed area and vertical planes through `∞`

`sarea`, `verticalPlaneThrough b c` (the vertical geodesic plane through `∞`, `b`, `c`: a
point lies on it iff its horizontal projection is on the line `bc`, at any height) and the
oriented half-space `verticalHalfSpaceThrough b c i` are ring algebra, stated over any
commutative ring in `QOU.Core.SignedAreaVerticalPlane` and re-exported here under their
old names. -/

export QOU.Core.SignedAreaVerticalPlane (sarea sarea_affine sarea_swap verticalPlaneThrough
  verticalHalfSpaceThrough verticalHalfSpaceThrough_disjoint_plane)

/-! ### The geodesic faces used downstream

The load-bearing geodesic faces are `verticalPlaneThrough` / `verticalHalfSpaceThrough`
(above) and `hemisphere` / `hemisphereExterior` (`GeodesicFaceH3`); `idealTetrahedron`
(`IdealTetFromVertices`) is their intersection.  A general
`geodesicPlaneThrough a b c` three-boundary-point constructor was removed as unused
infrastructure (nothing downstream consumed it, and its finite-triple slot was only
correct in Milnor normalization).  The upcoming hyperbolic-metric backfill (draining
the totally-geodesic *citation* into a *proof*) rebuilds this layer directly on the
metric. -/

end QOU.Archimedean
