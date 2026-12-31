import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffGrad
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.DivCurl
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.IntegralCurl

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere

The curl has no divergence (`div_curl`) and is symmetric in `L²` (`integral_curl`). So a field without divergence and curl is zero
(`eq_zero`), and the four properties determine the operator.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/
