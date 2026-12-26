import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.HasDegsDegree
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.HasDegsSlice
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.SphMapHasDegs

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori

`HasDegs G p`: the continuous map `G` is homotopic to a continuously differentiable map with the degrees `p`. The degree of
`exp (2π (a·x) G)` is `2 (a·p)` (`HasDegs.degree`), and the restriction to a coordinate torus keeps the degree there (`HasDegs.slice`).

-- Ref: [dgkmsv2009] §2 and §3.
-/
