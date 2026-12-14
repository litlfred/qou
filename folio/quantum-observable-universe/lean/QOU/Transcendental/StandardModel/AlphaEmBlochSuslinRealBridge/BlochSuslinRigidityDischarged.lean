import QOU.Transcendental.StandardModel.AlphaEmBlochSuslinRealBridge.ArchimedeanLimitHyperbolicInvAndInvSq

/-!
# `AlphaEmBlochSuslinRealBridge`, step 3 of 5: `bloch_suslin_rigidity_discharged`

Split from `QOU.Transcendental.StandardModel.AlphaEmBlochSuslinRealBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmBlochSuslinRealBridge.lean`.

Archimedean step: T1 bloch_suslin_rigidity_discharged
-/

set_option autoImplicit false
namespace QOU.Transcendental.StandardModel
namespace AlphaEmBlochSuslinRealBridge
open QOU.QInteger (qIntBal)
open _root_.QPochhammer (ArchimedeanLimit archimedeanLimit_zero LiTwo LiTwo_duplication)
open _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogPartAConvergence _root_.DilogReflection _root_.BlochWignerLobachevsky
open QOU.Archimedean
  (BlochSymmetric SuslinFiveTerm BlochSuslinRigidity blochSuslinRigidity_blochD
   real_slice_eq_zero archimedean_functor_uniqueness_complex figure8_calibration_complex
   not_archimedeanLimit_of_lt_neg_one bringSurfaceArea bringZeroModeValue firstBetti)
open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (habiroNorm hHecke habiroNorm_eq_rational_mul_zeroModes)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
  (IsTwoLoopBringFixedPoint twoLoopBringCubic twoLoopBringFixedPoint_iff_cubic
   twoLoop_blochB3_tiling_measure AlphaEmTwoLoopBlochSchwingerClass)
open QOU.Archimedean.AlphaEmFormCConditionalContent
  (FormCPinned formCPinned_iff deltaB3 deltaB3_nonneg deltaReq habiroNorm_pos firstBetti_four_pos)
open QOU.MassTheory.EmTwoLoopMeasureConnected (LoopMeasure connected connected_of_target)
open QOU.StandardModel.ElectroweakConditionalDischarge (bringMapBettiOne)
open QOU.StandardModel.AlphaEmConditionalReduction
  (em_bringZeroMode_from_finite_map FormBMinimalKernelClass
   formBMinimalKernel_imp_twoLoopZeroFixedPoint trivialModelFormB)

/-! ## §2 Unconditional `ℂ \ {0, 1}` Bloch–Suslin Rigidity vs Real-Slice Collapse -/

section BlochSuslinComplexDischarged

/-- **Unconditional `ℂ \ {0, 1}` Bloch–Suslin Rigidity & Real-Slice Vanishing Theorem:**
1. Every `BlochSymmetric` function vanishes identically on the real line (`real_slice_eq_zero`);
2. Off the real line (`ℂ \ {0, 1}`), `BlochSuslinRigidity QOU.Archimedean.FiveTermProof.blochD`
   holds **unconditionally** (`blochSuslinRigidity_blochD`): any continuous `BlochSymmetric`
   function `τ_arch` satisfying `SuslinFiveTerm` is uniquely proportional to `FiveTermProof.blochD`. -/
theorem bloch_suslin_rigidity_discharged (τ_arch : ℂ → ℝ)
    (h_cont : ContinuousOn τ_arch {0, 1}ᶜ)
    (h_sym : BlochSymmetric τ_arch)
    (h_five : SuslinFiveTerm τ_arch) :
    (∀ x : ℝ, τ_arch (x : ℂ) = 0) ∧
    ∃ c : ℝ, ∀ z : ℂ, z ≠ 0 → z ≠ 1 → τ_arch z = c * QOU.Archimedean.FiveTermProof.blochD z :=
  ⟨real_slice_eq_zero τ_arch h_sym,
    archimedean_functor_uniqueness_complex
      QOU.Archimedean.FiveTermProof.blochD τ_arch h_cont h_sym h_five⟩

end BlochSuslinComplexDischarged

end AlphaEmBlochSuslinRealBridge
end QOU.Transcendental.StandardModel
