import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.TcLApply

/-!
# The invariant tensors of the flag manifold, step 12 of 31: `contDiff_csmul`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_csmul`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- Multiplication of a real linear map by a complex number, as a real linear map. -/
noncomputable def cmulL : ℂ →L[ℝ] (E6 →L[ℝ] ℂ) →L[ℝ] (E6 →L[ℝ] ℂ) :=
  ContinuousLinearMap.compL ℝ E6 ℂ ℂ ∘L ContinuousLinearMap.mul ℝ ℂ

theorem contDiff_csmul {f : E6 → ℂ} {φ : E6 → E6 →L[ℝ] ℂ} (hf : ContDiff ℝ ∞ f)
    (h : ContDiff ℝ ∞ φ) : ContDiff ℝ ∞ fun u => f u • φ u :=
  (cmulL.contDiff.comp hf).clm_apply h

end QOU.Eightfold.ButruilleNK.Flag
