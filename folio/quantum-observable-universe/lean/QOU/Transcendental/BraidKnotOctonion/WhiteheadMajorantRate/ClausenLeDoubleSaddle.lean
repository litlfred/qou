import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.ClausenTwoPiSubEq

/-!
# `WhiteheadMajorantRate`, step 2 of 14: `clausen_le_double_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T3 clausen_le_double_saddle
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- `clausen` never exceeds twice its saddle value on `[0, 2π]`:
    `clausen y ≤ 2·clausen(π/2)`.  On `[0, π]` this is the sibling brick
    `clausen_diff_le` plus `clausen(y+π) = −clausen(π−y) ≤ 0`; on `[π, 2π]`
    the function is `≤ 0` by antisymmetry. -/
theorem clausen_le_double_saddle {y : ℝ} (h0 : 0 ≤ y) (h2 : y ≤ 2 * π) :
    clausen y ≤ 2 * clausen (π / 2) := by
  have hpi := Real.pi_pos
  have hsp : 0 ≤ clausen (π / 2) :=
    QOU.Knot.WhiteheadSaddle.clausen_nonneg (by positivity) (by linarith)
  rcases le_total y π with hyπ | hyπ
  · have hdiff := QOU.Knot.WhiteheadSaddle.clausen_diff_le h0 hyπ
    have hshift : clausen (y + π) = -clausen (π - y) := by
      have h := clausen_two_pi_sub_eq (x := π - y) (by linarith) (by linarith)
      rw [show 2 * π - (π - y) = y + π by ring] at h
      exact h
    have hnn : 0 ≤ clausen (π - y) :=
      QOU.Knot.WhiteheadSaddle.clausen_nonneg (by linarith) (by linarith)
    have : clausen y - clausen (y + π) ≤ 2 * clausen (π / 2) := hdiff
    rw [hshift] at this
    linarith
  · have hanti := clausen_two_pi_sub_eq (x := 2 * π - y) (by linarith)
      (by linarith)
    rw [show 2 * π - (2 * π - y) = y by ring] at hanti
    have hnn : 0 ≤ clausen (2 * π - y) :=
      QOU.Knot.WhiteheadSaddle.clausen_nonneg (by linarith) (by linarith)
    linarith [hanti]

end QOU.Knot.FigureEightVolume
