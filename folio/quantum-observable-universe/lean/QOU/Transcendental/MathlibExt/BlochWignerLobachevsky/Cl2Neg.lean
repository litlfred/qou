import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.SummableClausen

/-!
# `BlochWignerLobachevsky`, step 2 of 16: `Cl_2_neg`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 Cl_2_neg
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- **`Cl₂` is odd.** Termwise from `sin(−x) = −sin x`. -/
theorem Cl_2_neg (θ : ℝ) : Cl_2 (-θ) = -Cl_2 θ := by
  unfold Cl_2
  rw [← tsum_neg]
  congr 1
  funext k
  rw [mul_neg, Real.sin_neg, neg_div]

end BlochWignerLobachevsky
