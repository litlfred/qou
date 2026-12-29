import QOU.Transcendental.BraidsAndKnots.KZ4.HasFDerivAtOmegax

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.KZ4`: `hasFDerivAt_Ωy`. Statement and proof unchanged. -/

namespace QOU.KZ.KZ4
open Set
variable {R : Type*} [NormedRing R]
open Res
variable [NormedAlgebra ℂ R] {t : Res R}
section Smooth
variable (t)

theorem hasFDerivAt_Ωy {p : ℝ × ℝ} (hp : p ∈ Δ) : HasFDerivAt t.Ωy (fderiv ℝ t.Ωy p) p :=
  ((contDiffAt_Ωy t hp).differentiableAt one_ne_zero).hasFDerivAt

end Smooth
end QOU.KZ.KZ4
