import QOU.Transcendental.BraidsAndKnots.KZ4.HasFDerivAtOmegay

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.KZ4`: `continuousOn_fderiv_Ωx`. Statement and proof unchanged. -/

namespace QOU.KZ.KZ4
open Set
variable {R : Type*} [NormedRing R]
open Res
variable [NormedAlgebra ℂ R] {t : Res R}
section Smooth
variable (t)

theorem continuousOn_fderiv_Ωx : ContinuousOn (fderiv ℝ t.Ωx) Δ :=
  (ContDiffOn.continuousOn_fderiv_of_isOpen (fun _ hp => (contDiffAt_Ωx t hp).contDiffWithinAt)
    isOpen_Δ le_rfl)

end Smooth
end QOU.KZ.KZ4
