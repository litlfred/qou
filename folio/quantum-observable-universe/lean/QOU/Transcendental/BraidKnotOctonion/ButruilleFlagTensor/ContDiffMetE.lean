import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.MetApply

/-!
# The invariant tensors of the flag manifold, step 19 of 31: `contDiff_metE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_metE`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

-- Lean v4.35 port: Mathlib's own value; `IsBoundedSMul ℝ (E6 →L[ℝ] E6 →L[ℝ] ℝ)` needs it.
set_option maxSynthPendingDepth 3 in
theorem contDiff_metE : ContDiff ℝ ∞ (metE T) := by
  have hA : ContDiff ℝ ∞ facA := contDiff_lenQ.mul (contDiff_nfP.mul contDiff_nfP)
  have hB : ContDiff ℝ ∞ facB := contDiff_nfP.mul contDiff_nfQ
  have hC : ContDiff ℝ ∞ facC := contDiff_lenP.mul (contDiff_nfQ.mul contDiff_nfQ)
  exact (((contDiff_const.mul hA).smul (contDiff_sqL contDiff_saL)).add
    ((contDiff_const.mul hB).smul (contDiff_sqL contDiff_beL))).add
    ((contDiff_const.mul hC).smul (contDiff_sqL contDiff_tcL))

end QOU.Eightfold.ButruilleNK.Flag
