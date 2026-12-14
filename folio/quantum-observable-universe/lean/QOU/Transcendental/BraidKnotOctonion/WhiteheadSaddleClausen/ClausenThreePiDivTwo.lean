import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.IntervalIntegrableLogTwoSinPi

/-!
# `WhiteheadSaddleClausen`, step 4 of 28: `clausen_three_pi_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T1 clausen_three_pi_div_two
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- `clausen(3π/2) = −clausen(π/2)` (via the `clausen↔Cl_2` bridge + `Cl_2_two_pi_sub`). -/
theorem clausen_three_pi_div_two :
    QOU.Knot.clausen (3 * π / 2) = -QOU.Knot.clausen (π / 2) := by
  have hpi := Real.pi_pos
  have h1 : (3 * π / 2) ∈ Set.Ioo (0:ℝ) (2 * π) := ⟨by linarith, by linarith⟩
  have h2 : (π / 2) ∈ Set.Ioo (0:ℝ) (2 * π) := ⟨by linarith, by linarith⟩
  rw [QOU.Knot.clausen_eq_series h1, QOU.Knot.clausen_eq_series h2,
      show 3 * π / 2 = 2 * π - π / 2 by ring, QOU.Knot.Cl_2_two_pi_sub]

end QOU.Knot.WhiteheadSaddle
