import QOU.StandardModel.AlphaEmBlochCatalanConditionalDischarge
import QOU.StandardModel.AlphaEmConditionalReduction
import QOU.Transcendental.MathlibExt.DilogPartAConvergence
import QOU.Transcendental.MassTheory.ArchimedeanLimitDomain
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `AlphaEmBlochSuslinRealBridge`, step 1 of 5: `archimedeanLimit_Ico_zero_one`

Split from `QOU.Transcendental.StandardModel.AlphaEmBlochSuslinRealBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmBlochSuslinRealBridge.lean`.

Archimedean step: T1 archimedeanLimit_Ico_zero_one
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

/-! ## §1 Unconditional Faddeev `ArchimedeanLimit` Discharge on `[0, 1)` & Hyperbolic `q⁻¹`, `q⁻²` -/

section ArchimedeanLimitDischarged

/-- **Unconditional Faddeev `ArchimedeanLimit` on `[0, 1)` (`archimedeanLimit_Ico_zero_one`):**
Every `x ∈ [0, 1)` satisfies `ArchimedeanLimit x` with **zero unproved hypotheses**, whereas every
`x < -1` refutes the uncontinued `tsum` statement (`not_archimedeanLimit_of_lt_neg_one`). -/
theorem archimedeanLimit_Ico_zero_one {x : ℝ} (hx : x ∈ Set.Ico (0 : ℝ) 1) :
    ArchimedeanLimit x := by
  rcases eq_or_lt_of_le hx.1 with rfl | hpos
  · exact archimedeanLimit_zero
  · exact archimedeanLimit_Ioo hpos hx.2

end ArchimedeanLimitDischarged
end AlphaEmBlochSuslinRealBridge
end QOU.Transcendental.StandardModel
