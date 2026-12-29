import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.SqLApply

/-!
# The invariant tensors of the flag manifold, step 17 of 31: `contDiff_sqL`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_sqL`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_sqL {φ : E6 → E6 →L[ℝ] ℂ} (h : ContDiff ℝ ∞ φ) :
    ContDiff ℝ ∞ fun u => sqL (φ u) := by
  have h1 : ContDiff ℝ ∞ fun u => Complex.reCLM ∘L φ u := contDiff_const.clm_comp h
  have h2 : ContDiff ℝ ∞ fun u => Complex.imCLM ∘L φ u := contDiff_const.clm_comp h
  exact (h1.smulRight h1).add (h2.smulRight h2)

end QOU.Eightfold.ButruilleNK.Flag
