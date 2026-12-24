import QOU.Transcendental.FluidDynamics.TripleLinking.SphereAverage.IntegralCompMul

/-!
# The average of a function on the 3-sphere along a map of the 3-torus

For a map `f` of the 3-torus into the unit quaternions, `∫ H(f(x) g) f^*(vol)` depends only on the norm of the quaternion `g`
(`integral_comp_mul`): the derivative along an invariant vector field is the integral of a divergence.

-- Ref: [dgkmsv2009] §2; standard proof that the integral of a top form over a torus factors through its class.
-/
