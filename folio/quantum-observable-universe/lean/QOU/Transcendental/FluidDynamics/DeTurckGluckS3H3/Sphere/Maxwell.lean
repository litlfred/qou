import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.ConvGrad
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.ConvPot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.SumDiv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.SumLeftBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.SumMaxwell

/-!
# Properties of the Biot–Savart integral on the 3-sphere

For `V` of class `C¹`: `div BS(V) = 0`, `curl BS(V) = V - ∇ pot(V)`, `BS(∇f) = 0`, and the two formulas for `BS` agree.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/
