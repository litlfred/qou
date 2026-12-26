import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.SphDegMulAux

/-!
# The degree of maps of the 3-torus into the 3-sphere

`sphDeg f` is the integral of the pulled back volume form of the 3-sphere, divided by the volume `2π²`, for a map `f` of the
3-torus into the unit quaternions. `sphDeg_mul_aux`: it is additive for products of twice differentiable maps. By `vol3_add`
the difference of the two sides is the integral of a divergence.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/
