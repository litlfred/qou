import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.BSEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.CrossLApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.ImV
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.IntegrableJ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.IntegrableKerL
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.IntegrableQ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.KerLApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.LeftFirst
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.LeftThird
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.PotEq

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/
