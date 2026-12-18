import QOU.Transcendental.MathlibExt.Polylog.Clausen.MemIccDiv

/-!
# `Clausen`, step 3 of 15: `two_pi_mul_div`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T1 two_pi_mul_div
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

lemma two_pi_mul_div (n : ℕ) (θ : ℝ) : 2 * π * n * (θ / (2 * π)) = n * θ := by
  have : (2 * π) ≠ 0 := by positivity
  field_simp

end Polylog.Clausen
