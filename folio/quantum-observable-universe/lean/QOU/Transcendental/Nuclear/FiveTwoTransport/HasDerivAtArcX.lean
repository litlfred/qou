import QOU.Transcendental.Nuclear.FiveTwoTransport.ArcXNeZero

/-!
# `FiveTwoTransport`, step 2 of 11: `hasDerivAt_arcX`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T3 hasDerivAt_arcX
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem hasDerivAt_arcX (φ : ℝ) : HasDerivAt arcX (Complex.I * arcX φ) φ := by
  have hlin : HasDerivAt (fun s : ℝ => (s : ℂ) * Complex.I) Complex.I φ := by
    simpa using (Complex.ofRealCLM.hasDerivAt (x := φ)).mul_const Complex.I
  have h := hlin.cexp
  unfold arcX
  rw [mul_comm Complex.I]
  exact h

end QOU.QBeta.FiveTwoDeformedSaddle
