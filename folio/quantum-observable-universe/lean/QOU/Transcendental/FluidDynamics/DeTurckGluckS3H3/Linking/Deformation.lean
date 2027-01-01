import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.ContinuousOnDang
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.IntegralDeriv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.IntegralZeroFst
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.IntegralZeroSnd
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.IntegrableConeForm

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations

For closed curves `x`, `y` in `ℝ⁴`, a vector `p` and functions `α, β, δ` of `ρ ∈ [0, 1]` the map `Z = α x(s) - β y(t) + δ p` has the integral
of its angular form over `(ρ, s, t)`. If `α = 0` for `ρ = 0`, `β = 0` for `ρ = 1`, and `Z` has no zero, then the integral does not change when
`α, β, δ` are deformed (`coneInt_deform`). The proof is Stokes' theorem: the derivative in the parameter `σ` of the deformation is, by
`dang_closed`, a sum of derivatives in `ρ`, `s` and `t`, whose integrals vanish.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/
