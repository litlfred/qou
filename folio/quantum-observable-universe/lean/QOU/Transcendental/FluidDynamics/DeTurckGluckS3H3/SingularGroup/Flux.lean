import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux.IntegralSumFlow

/-!
# The divergence theorem on a group for fields with a singularity at the identity

`F a` are functions on `G`, singular at `1`, and `F' a` is the derivative of `F a` along the flow of `g a`. If the flux of `F` through small
spheres about `1`, measured by the functions `χ n` that cut out `1`, tends to `v₀`, then `∫ ∑ a, F' a = - v₀` (`integral_sum_flow`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7.
-/
