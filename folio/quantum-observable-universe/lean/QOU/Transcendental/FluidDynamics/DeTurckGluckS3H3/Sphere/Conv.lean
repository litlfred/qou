import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.DAdd
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.DConv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.DSmul

/-!
# Convolutions on the 3-sphere

`conv K V y = ∫ K(z) V(y z) dz`. It is of class `Cⁿ` with `V`, and its derivative along a frame vector is the integral of the kernel
against the derivative of `z ↦ V(y z)` along a flow.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/
