import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.SphDegExpMap

/-!
# The degree of a map that commutes with a map into the 2-sphere

`sphDeg_expMap`: for a map `G` of the 3-torus into the imaginary unit quaternions with degrees `p` on the coordinate tori and an integer vector
`a`, the map `exp (2π (a·x) G(x))` into the 3-sphere has degree `2 (a·p)`.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/
