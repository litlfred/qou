import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.TanNegOfPiDivTwoLtOfLtPi

/-!
# `ObtuseWedgeDegenerate`, step 2 of 18: `wedgeAt_inner_neg_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 wedgeAt_inner_neg_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **At an obtuse half-angle the wedge lies strictly on the FAR side of the
apex.**  The defining inequality `|⟨w,v⟩| < ⟨w,u⟩ · tan ψ` has a non-negative
left side, so it forces `⟨w,u⟩ · tan ψ > 0`; with `tan ψ < 0` that gives
`⟨w,u⟩ < 0`.

This is the precise sense in which `wedgeAt` is acute-only: at `ψ > π/2` it does
not degenerate to something smaller, it moves to the other side of the
circumcentre. -/
theorem wedgeAt_inner_neg_of_obtuse {R θ ψ : ℝ} (h1 : π / 2 < ψ) (h2 : ψ < π)
    {w : ℝ × ℝ} (hw : w ∈ wedgeAt R θ ψ) :
    w.1 * Real.cos θ + w.2 * Real.sin θ < 0 := by
  obtain ⟨-, hside⟩ := hw
  have habs : (0 : ℝ) ≤ |(-(w.1 * Real.sin θ) + w.2 * Real.cos θ)| := abs_nonneg _
  have hprod : 0 < (w.1 * Real.cos θ + w.2 * Real.sin θ) * Real.tan ψ :=
    lt_of_le_of_lt habs hside
  have htan : Real.tan ψ < 0 := tan_neg_of_pi_div_two_lt_of_lt_pi h1 h2
  by_contra hcon
  push_neg at hcon
  nlinarith [hprod, htan, hcon]

end QOU.Archimedean.HyperbolicVolume
