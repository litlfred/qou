import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.CpxApply

/-!
# The invariant tensors of the flag manifold, step 22 of 31: `contDiff_cpxE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_cpxE`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

theorem contDiff_cpxE : ContDiff ℝ ∞ (cpxE T) := by
  have k (c : ℂ) : ContDiff ℝ ∞ fun _ : E6 => c := contDiff_const
  have h0 : ContDiff ℝ ∞ (cpx0 T) := (contDiff_csmul (k T.p) contDiff_saL).add
    (contDiff_csmul ((contDiff_eeC 0).mul (k T.q)) contDiff_beL)
  have h1 : ContDiff ℝ ∞ (cpx1 T) :=
    (contDiff_csmul ((contDiff_toC 2).mul (k T.p)) contDiff_saL).add
    (contDiff_csmul ((contDiff_eeC 1).mul (k T.q)) contDiff_beL)
  have h2 : ContDiff ℝ ∞ (cpx2 T) :=
    (contDiff_csmul ((contDiff_eeC 2).mul (k T.q)) contDiff_beL).add
    (contDiff_csmul (k T.r) contDiff_tcL)
  exact ((contDiff_const.clm_comp h0).add (contDiff_const.clm_comp h1)).add
    (contDiff_const.clm_comp h2)

end QOU.Eightfold.ButruilleNK.Flag
