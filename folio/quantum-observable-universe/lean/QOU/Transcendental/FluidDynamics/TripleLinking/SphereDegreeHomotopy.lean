import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.SphDegHomotopy

/-!
# The degree of maps into the 3-sphere is a homotopy invariant

`sphDeg_homotopy`: two continuously differentiable maps of the 3-torus into the 3-sphere that are homotopic through continuous maps
have the same degree. The step is `sphDeg_half`: a map into a half sphere has degree zero. If `h` is its square root, then
`deg f = 2 deg h`, while the first derivatives of `h` are smaller by the factor `1/√2`; the degree is cubic in them, so iteration gives zero.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/
