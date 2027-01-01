import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtImOfHasDerivAt

/-!
# `BlochWignerFiveTermInstance`, step 3 of 24: `hasFDerivAt_re_of_hasDerivAt`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 hasFDerivAt_re_of_hasDerivAt
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

theorem hasFDerivAt_re_of_hasDerivAt {g : ℂ → ℂ} {d z : ℂ} (h : HasDerivAt g d z) :
    HasFDerivAt (fun w => (g w).re)
      (Complex.reCLM.comp ((ContinuousLinearMap.mul ℝ ℂ) d)) z := by
  have h1 := (h.hasFDerivAt.restrictScalars ℝ)
  have := Complex.reCLM.hasFDerivAt.comp z h1
  have heq : (ContinuousLinearMap.mul ℝ ℂ) d =
      ContinuousLinearMap.restrictScalars ℝ (ContinuousLinearMap.toSpanSingleton ℂ d) := by
    ext v; simp [mul_comm]
  rw [heq]
  exact this

end QOU.Archimedean.FiveTermProof
