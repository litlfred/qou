import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 1 of 15: `cos_nat_mul_pi'`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T1 cos_nat_mul_pi'
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

lemma cos_nat_mul_pi' (n : ℕ) : Real.cos (n * π) = (-1 : ℝ) ^ n := by
  simpa using Real.cos_nat_mul_pi_sub 0 n

end Polylog.Clausen
