import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.CotFivePiDivSix
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle

/-!
# `LobTaylorSaddle`, step 7 of 7: `abs_Lob_taylor_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_Lob_taylor_saddle
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`Λ` at the saddle.**  The linear term is absent because `Λ′(θ*) = 0`;
the quadratic coefficient is `√3/2 = |cot θ*|/2`. -/
theorem abs_Lob_taylor_saddle {θ M : ℝ}
    (hmem : ∀ x ∈ Set.uIcc (5 * π / 6) θ, 0 < x ∧ x < π)
    (hM : ∀ x ∈ Set.uIcc (5 * π / 6) θ, 1 / Real.sin x ^ 2 ≤ M) :
    |Lob θ - (Lob (5 * π / 6) + Real.sqrt 3 * ((θ - 5 * π / 6) ^ 2 / 2))|
      ≤ M * |θ - 5 * π / 6| ^ 3 / 6 := by
  have h := abs_Lob_taylor_two hmem hM
  -- cot FIRST: rewriting `sin(5π/6)` first would break `cos/sin` into `cos/(1/2)`
  rw [cot_five_pi_div_six, sin_five_pi_div_six] at h
  have hlog : Real.log (2 * (1 / 2 : ℝ)) = 0 := by norm_num
  rw [hlog] at h
  have heq : Lob (5 * π / 6) - 0 * (θ - 5 * π / 6)
        - -Real.sqrt 3 * ((θ - 5 * π / 6) ^ 2 / 2)
      = Lob (5 * π / 6) + Real.sqrt 3 * ((θ - 5 * π / 6) ^ 2 / 2) := by ring
  rwa [heq] at h

end QOU.Knot.FigureEightVolume
