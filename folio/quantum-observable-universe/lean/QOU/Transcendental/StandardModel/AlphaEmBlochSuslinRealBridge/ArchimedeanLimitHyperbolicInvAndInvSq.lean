import QOU.Transcendental.StandardModel.AlphaEmBlochSuslinRealBridge.ArchimedeanLimitIcoZeroOne

/-!
# `AlphaEmBlochSuslinRealBridge`, step 2 of 5: `archimedeanLimit_hyperbolic_inv_and_inv_sq`

Split from `QOU.Transcendental.StandardModel.AlphaEmBlochSuslinRealBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmBlochSuslinRealBridge.lean`.

Archimedean step: T3 archimedeanLimit_hyperbolic_inv_and_inv_sq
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
section ArchimedeanLimitDischarged

/-- **Hyperbolic Substrate Arguments `q⁻¹` and `q⁻²` Satisfy `ArchimedeanLimit` Unconditionally:**
For every `q : ℝ` with `1 < q` (in particular at the proton pin `q₀^{(p)} ≈ 1.10997858`), both
`q⁻¹` and `(q ^ 2)⁻¹` lie strictly inside `(0, 1)` and satisfy `ArchimedeanLimit` + Landen duplication. -/
theorem archimedeanLimit_hyperbolic_inv_and_inv_sq {q : ℝ} (hq : 1 < q) :
    q⁻¹ ∈ Set.Ioo (0 : ℝ) 1 ∧
    (q ^ 2)⁻¹ ∈ Set.Ioo (0 : ℝ) 1 ∧
    ArchimedeanLimit q⁻¹ ∧
    ArchimedeanLimit (q ^ 2)⁻¹ ∧
    LiTwo q⁻¹ + LiTwo (-q⁻¹) = (1 / 2) * LiTwo ((q ^ 2)⁻¹) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2_gt : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have hinv_pos : 0 < q⁻¹ := inv_pos.mpr hq0
  have hinv_lt : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hinv2_pos : 0 < (q ^ 2)⁻¹ := inv_pos.mpr (lt_trans zero_lt_one hq2_gt)
  have hinv2_lt : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2_gt
  have habs : |q⁻¹| < 1 := by rwa [abs_of_pos hinv_pos]
  have hsq : (q⁻¹) ^ 2 = (q ^ 2)⁻¹ := inv_pow q 2
  refine ⟨⟨hinv_pos, hinv_lt⟩, ⟨hinv2_pos, hinv2_lt⟩,
    archimedeanLimit_Ioo hinv_pos hinv_lt,
    archimedeanLimit_Ioo hinv2_pos hinv2_lt, ?_⟩
  rw [← hsq]
  exact LiTwo_duplication q⁻¹ habs

end ArchimedeanLimitDischarged

end AlphaEmBlochSuslinRealBridge
end QOU.Transcendental.StandardModel
