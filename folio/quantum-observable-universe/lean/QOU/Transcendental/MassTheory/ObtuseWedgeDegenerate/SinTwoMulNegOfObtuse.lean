import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.OriginNotMemWedgeAtOfObtuse

/-!
# `ObtuseWedgeDegenerate`, step 5 of 18: `sin_two_mul_neg_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 sin_two_mul_neg_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`sin 2γ < 0` for an obtuse `γ`.**  `sin (2γ) = 2 sin γ cos γ` with
`sin γ > 0` and `cos γ < 0` on `(π/2, π)`. -/
theorem sin_two_mul_neg_of_obtuse {γ : ℝ} (h1 : π / 2 < γ) (h2 : γ < π) :
    Real.sin (2 * γ) < 0 := by
  rw [Real.sin_two_mul]
  have hs : 0 < Real.sin γ :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [Real.pi_pos]) h2
  have hc : Real.cos γ < 0 :=
    Real.cos_neg_of_pi_div_two_lt_of_lt h1 (by linarith [Real.pi_pos])
  nlinarith [hs, hc]

end QOU.Archimedean.HyperbolicVolume
