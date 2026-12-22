import QOU.Transcendental.MassTheory.KohnoTwoPoint.ExchangeEqConjRCheck

/-!
# `KohnoTwoPoint`, step 3 of 5: `real_q_admissible`

Split from `QOU.Transcendental.MassTheory.KohnoTwoPoint` so that each module carries one archimedean step.
The file's overview is in `KohnoTwoPoint.lean`. Statement and proof unchanged.

Archimedean step: T3 real_q_admissible
-/

open Set
namespace QOU.Mass.KohnoTwoPoint
section Analysis

/-- At a real `q > 1` the hypothesis `q² + 1 ≠ 0` holds, so the theorem applies
at the purely imaginary coupling `λ = ln q / (iπ)` (`c = iπλ = ln q`). -/
lemma real_q_admissible (q : ℝ) (hq : 1 < q) :
    Complex.exp (Real.log q : ℂ) ^ 2 + 1 ≠ 0 := by
  have hpos : (0 : ℝ) < q := by linarith
  rw [← Complex.ofReal_exp, Real.exp_log hpos]
  have : ((q : ℂ) ^ 2 + 1) = ((q ^ 2 + 1 : ℝ) : ℂ) := by push_cast; ring
  rw [this, Complex.ofReal_ne_zero]
  positivity

end Analysis
end QOU.Mass.KohnoTwoPoint
