import QOU.Transcendental.MassTheory.MassVolDensity.HCrossingEqTwoSinhLog

/-!
# `MassVolDensity`, step 2 of 13: `bracket_2_q_eq_two_cosh_log`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T3 bracket_2_q_eq_two_cosh_log
-/

namespace QOU.Mass

/-- **`[2]_q = 2·cosh(log q)`** — the doublet integer is the *even*
    hyperbolic function of the rapidity. At q₀ this is the recurring
    `≈ 2.0109` Hecke/HOMFLY weight. -/
theorem bracket_2_q_eq_two_cosh_log (q : ℝ) (hq : 0 < q) :
    bracket_2_q q = 2 * Real.cosh (Real.log q) := by
  unfold bracket_2_q
  rw [Real.cosh_eq, Real.exp_log hq, Real.exp_neg, Real.exp_log hq]
  ring

end QOU.Mass
