import QOU.Transcendental.MathlibExt.Polylog.Clausen.SummableClausenTwo

/-!
# `Clausen`, step 12 of 15: `hasSum_clausenTwo`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T2 hasSum_clausenTwo
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- `Σ sin(nθ)/n²` sums to `Cl₂(θ)`. -/
theorem hasSum_clausenTwo (θ : ℝ) :
    HasSum (fun n : ℕ => Real.sin (n * θ) / (n : ℝ) ^ 2) (clausenTwo θ) :=
  (summable_clausenTwo θ).hasSum

end Polylog.Clausen
