import QOU.Transcendental.FluidDynamics.DSSTailMatching

/-! Chain step of `QOU.Transcendental.FluidDynamics.DSSTailMatching`: `gamma_sectorA_ne_zero`. Statement and proof unchanged. -/

namespace QOU.FluidDynamics.DSSTailMatching
open scoped InnerProductSpace
section Kummer
open Complex

/-- `a` is never a pole of `Γ`: `Γ(a) ≠ 0`, so `1/Γ(a) ≠ 0`. -/
theorem gamma_sectorA_ne_zero (l : ℕ) (μ : ℝ) : Gamma (sectorA l μ) ≠ 0 :=
  Complex.Gamma_ne_zero_of_re_pos (sectorA_re_pos l μ)

end Kummer
end QOU.FluidDynamics.DSSTailMatching
