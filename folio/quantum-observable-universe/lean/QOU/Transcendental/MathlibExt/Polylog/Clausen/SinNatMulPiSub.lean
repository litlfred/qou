import QOU.Transcendental.MathlibExt.Polylog.Clausen.HasSumClausenTwo

/-!
# `Clausen`, step 13 of 15: `sin_nat_mul_pi_sub`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T1 sin_nat_mul_pi_sub
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- `sin(n(π − θ)) = −(−1)^n sin(nθ)`. -/
lemma sin_nat_mul_pi_sub (n : ℕ) (θ : ℝ) :
    Real.sin (n * (π - θ)) = -((-1 : ℝ) ^ n * Real.sin (n * θ)) := by
  rw [mul_sub, Real.sin_sub, Real.sin_nat_mul_pi, cos_nat_mul_pi']
  ring

end Polylog.Clausen
