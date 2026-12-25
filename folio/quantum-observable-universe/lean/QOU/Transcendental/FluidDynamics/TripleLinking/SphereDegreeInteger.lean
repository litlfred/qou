import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.CoLQF
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.ExistsIntSphDeg
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.QFCoL

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer

`exists_int_sphDeg`. The map `(r, x) ↦ r f(x)` into the unit ball of `ℝ⁴` has the Jacobian determinant `r³ f^*(vol)`. By the area formula its
signed number of preimages is an integer almost everywhere; by `integral_comp_mul` it is equal to the degree almost everywhere.

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/
