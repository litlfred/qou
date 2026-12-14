import QOU.Transcendental.StandardModel.AlphaEmBlochSuslinRealBridge.BlochSuslinRigidityDischarged

/-!
# `AlphaEmBlochSuslinRealBridge`, step 4 of 5: `formC_connected_cumulant_iff`

Split from `QOU.Transcendental.StandardModel.AlphaEmBlochSuslinRealBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmBlochSuslinRealBridge.lean`.

Archimedean step: T3 formC_connected_cumulant_iff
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

/-! ## §3 Minimal Irreducible Physical Kernels for Form B & Form C + Non-Vacuity Witnesses -/

section MinimalPhysicalKernelsAndFormCExistence

/-- **Exact Connected-Cumulant Characterization of the Form-C Bloch-`B₃` Slot (`formC_connected_cumulant_iff`):**
For any `LoopMeasure ℝ` with `μ.μ₁ = 1 / (8 * Real.pi)` and one-loop graph value `θ = q + q⁻¹`
(`q + q⁻¹ ≠ 0`), realizing the additive Form-C weight-3 slot
`habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4))` as `θ * connected μ` is equivalent to
`connected μ = deltaB3 q / (64 * Real.pi ^ 2)`. -/
theorem formC_connected_cumulant_iff {q : ℝ} (hq : 0 < q) (μ : LoopMeasure ℝ) :
    (q + q⁻¹) * connected μ = habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4)) ↔
      connected μ = deltaB3 q / (64 * Real.pi ^ 2) := by
  have htwo_pos : 0 < q + q⁻¹ := add_pos hq (inv_pos.mpr hq)
  have htwo_ne : q + q⁻¹ ≠ 0 := ne_of_gt htwo_pos
  have htiling := (twoLoop_blochB3_tiling_measure q (deltaB3 q)).1
  rw [htiling]
  have hrhs : ((q + q⁻¹) * deltaB3 q) / (64 * Real.pi ^ 2) =
      (q + q⁻¹) * (deltaB3 q / (64 * Real.pi ^ 2)) := by ring
  rw [hrhs]
  exact mul_right_inj' htwo_ne

end MinimalPhysicalKernelsAndFormCExistence
end AlphaEmBlochSuslinRealBridge
end QOU.Transcendental.StandardModel
