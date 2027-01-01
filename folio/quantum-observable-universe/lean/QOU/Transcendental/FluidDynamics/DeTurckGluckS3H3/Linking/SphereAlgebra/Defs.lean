import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The denominator `|ρ x - (1-ρ) y|²` for unit vectors with inner product `c`. -/
def quad (c ρ : ℝ) : ℝ := ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c

/-- The integral of `1 / |ρ x - (1-ρ) y|²`. -/
noncomputable def quadInt (c : ℝ) : ℝ := ∫ ρ in (0 : ℝ)..1, (quad c ρ)⁻¹

/-- The integral of `ρ(1-ρ) / |ρ x - (1-ρ) y|⁴`. -/
noncomputable def quadInt₂ (c : ℝ) : ℝ := ∫ ρ in (0 : ℝ)..1, ρ * (1 - ρ) / quad c ρ ^ 2

end QOU.FluidDynamics.S3
