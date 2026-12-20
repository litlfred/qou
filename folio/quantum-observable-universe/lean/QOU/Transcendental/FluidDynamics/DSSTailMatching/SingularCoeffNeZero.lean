import QOU.Transcendental.FluidDynamics.DSSTailMatching.GrowthCoeffNeZero

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `singular_coeff_ne_zero`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section Kummer
open Complex

/-- The coefficient `Γ(b − 1)/Γ(a)` of the singular part `z^{1−b}` of the
decaying Kummer solution is nonzero in every sector. -/
theorem singular_coeff_ne_zero (l : ℕ) (μ : ℝ) :
    Gamma (sectorB l - 1) / Gamma (sectorA l μ) ≠ 0 :=
  div_ne_zero (Complex.Gamma_ne_zero_of_re_pos (sectorB_sub_one_re_pos l))
    (gamma_sectorA_ne_zero l μ)

end Kummer
end QOU.FluidDynamics.DSSTailMatching
