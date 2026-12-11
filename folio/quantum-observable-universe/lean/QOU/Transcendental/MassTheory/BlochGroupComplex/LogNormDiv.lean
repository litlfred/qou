import QOU.Transcendental.MassTheory.BlochGroupComplex.BlochWignerRegulatorMkGen

/-!
# `BlochGroupComplex`, step 6 of 12: `log_norm_div`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 log_norm_div
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-! ## A second five-term solution: Suslin's `δ` paired with `log‖·‖` -/

/-- `δℓ(z) = log‖z‖ · ℓ(log‖1 − z‖) − log‖1 − z‖ · ℓ(log‖z‖)`. -/
def deltaL (ℓ : ℝ →+ ℝ) (z : ℂ) : ℝ :=
  Real.log ‖z‖ * ℓ (Real.log ‖1 - z‖) - Real.log ‖1 - z‖ * ℓ (Real.log ‖z‖)

theorem log_norm_div {a b : ℂ} (ha : a ≠ 0) (hb : b ≠ 0) :
    Real.log ‖a / b‖ = Real.log ‖a‖ - Real.log ‖b‖ := by
  rw [norm_div, Real.log_div (norm_ne_zero_iff.2 ha) (norm_ne_zero_iff.2 hb)]

end
end QOU.Archimedean.BlochGroupComplex
