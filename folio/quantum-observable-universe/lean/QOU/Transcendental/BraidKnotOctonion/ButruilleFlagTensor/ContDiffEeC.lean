import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffNfQ

/-!
# The invariant tensors of the flag manifold, step 8 of 31: `contDiff_eeC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_eeC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- The components of the vector `ee`. -/
noncomputable def eeC (u : E6) : C3 := ee (nfP u : ℂ) (nfQ u : ℂ) (toC u)

theorem contDiff_eeC (i : Fin 3) : ContDiff ℝ ∞ fun u => eeC u i := by
  have hn : ContDiff ℝ ∞ fun u => (nfP u : ℂ) := Complex.ofRealCLM.contDiff.comp contDiff_nfP
  have hm : ContDiff ℝ ∞ fun u => (nfQ u : ℂ) := Complex.ofRealCLM.contDiff.comp contDiff_nfQ
  have sQ (j : Fin 3) := contDiff_star (contDiff_ptQ j)
  have sC (j : Fin 3) := contDiff_star (contDiff_toC j)
  fin_cases i
  · exact hm.mul ((sQ 1).sub ((sQ 0).mul (contDiff_toC 0)))
  · exact hm.mul ((sQ 2).sub ((sQ 0).mul (contDiff_toC 1)))
  · exact hn.mul ((sC 0).add ((sC 1).mul (contDiff_toC 2)))

end QOU.Eightfold.ButruilleNK.Flag
