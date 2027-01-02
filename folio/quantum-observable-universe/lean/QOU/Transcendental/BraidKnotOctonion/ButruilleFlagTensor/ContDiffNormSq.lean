import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffStar

/-!
# The invariant tensors of the flag manifold, step 3 of 31: `contDiff_normSq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_normSq`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_normSq {f : E6 → ℂ} (h : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ fun u => Complex.normSq (f u) := by
  have h1 : (fun u => Complex.normSq (f u)) = fun u => Complex.reCLM (f u * star (f u)) :=
    funext fun u => by
      rw [show star (f u) = (starRingEnd ℂ) (f u) from rfl, Complex.mul_conj]
      exact (Complex.ofReal_re _).symm
  rw [h1]
  exact Complex.reCLM.contDiff.comp (h.mul (contDiff_star h))

end QOU.Eightfold.ButruilleNK.Flag
