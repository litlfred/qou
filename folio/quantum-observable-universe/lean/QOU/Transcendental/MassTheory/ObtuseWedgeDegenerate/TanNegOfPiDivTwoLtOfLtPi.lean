import QOU.Transcendental.MassTheory.OrthoschemeTiling

/-!
# `ObtuseWedgeDegenerate`, step 1 of 18: `tan_neg_of_pi_div_two_lt_of_lt_pi`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 tan_neg_of_pi_div_two_lt_of_lt_pi
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`tan` is negative on `(π/2, π)`** — `sin > 0` and `cos < 0` there.
Mathlib names the `(-π/2, 0)` case (`Real.tan_neg_of_neg_of_pi_div_two_lt`) but
not this one. -/
theorem tan_neg_of_pi_div_two_lt_of_lt_pi {ψ : ℝ} (h1 : π / 2 < ψ) (h2 : ψ < π) :
    Real.tan ψ < 0 := by
  rw [Real.tan_eq_sin_div_cos]
  exact div_neg_of_pos_of_neg
    (Real.sin_pos_of_pos_of_lt_pi (by linarith [Real.pi_pos]) h2)
    (Real.cos_neg_of_pi_div_two_lt_of_lt h1 (by linarith [Real.pi_pos]))

end QOU.Archimedean.HyperbolicVolume
