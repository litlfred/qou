import QOU.Transcendental.FluidDynamics.DSSTailMatching.GammaSectorANeZero

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `growth_coeff_ne_zero`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section Kummer
open Complex

/-- The exponential-growth coefficient `Γ(b)/Γ(a)` of the regular Kummer
solution is nonzero in every sector. -/
theorem growth_coeff_ne_zero (l : ℕ) (μ : ℝ) :
    Gamma (sectorB l) / Gamma (sectorA l μ) ≠ 0 :=
  div_ne_zero (Complex.Gamma_ne_zero_of_re_pos (sectorB_re_pos l))
    (gamma_sectorA_ne_zero l μ)

end Kummer
end QOU.FluidDynamics.DSSTailMatching
