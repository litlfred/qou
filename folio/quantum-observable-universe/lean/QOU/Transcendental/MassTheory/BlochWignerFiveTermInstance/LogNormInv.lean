import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtCompOfHasDerivAt

/-!
# `BlochWignerFiveTermInstance`, step 10 of 24: `log_norm_inv`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 log_norm_inv
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

theorem log_norm_inv (z : ℂ) : Real.log ‖z⁻¹‖ = -Real.log ‖z‖ := by
  rw [norm_inv, Real.log_inv]

end QOU.Archimedean.FiveTermProof
