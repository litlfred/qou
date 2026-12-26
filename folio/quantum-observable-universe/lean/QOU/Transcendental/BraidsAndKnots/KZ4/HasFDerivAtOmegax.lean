import QOU.Transcendental.BraidsAndKnots.KZ4

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.KZ4`: `hasFDerivAt_Ωx`. Statement and proof unchanged. -/

namespace QOU.KZ.KZ4
open Set
variable {R : Type*} [NormedRing R]
open Res
variable [NormedAlgebra ℂ R] {t : Res R}
section Smooth
variable (t)

theorem hasFDerivAt_Ωx {p : ℝ × ℝ} (hp : p ∈ Δ) : HasFDerivAt t.Ωx (fderiv ℝ t.Ωx p) p :=
  ((contDiffAt_Ωx t hp).differentiableAt one_ne_zero).hasFDerivAt

end Smooth
end QOU.KZ.KZ4
