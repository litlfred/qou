import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.ContinuousOnKInt
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.KPPrimeRel

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance

For `c = cos α` let `J c = ∫₀¹ dρ / (ρ² + (1-ρ)² - 2ρ(1-ρ)c)` and `p`, `p'` its first two derivatives. They are defined and smooth for all
`c < 1`, also at `c = -1`, the point opposite to the pole. For `0 < α < π`, `J (cos α) = (π - α)/sin α`. The functions satisfy
`p (1 - c²) = c J + 1` and `p' (1 - c²) = 3 c p + J` on `[-1, 1)`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/
