import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumCl2Horn

/-!
# `ClausenHorn`, step 17 of 19: `hasSum_clausenTwo_horn`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 hasSum_clausenTwo_horn
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Clausen horn series** (Lewin (4.28)). For `0 < θ < 2π`,
`Cl₂(θ) − θ + θ log θ = Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n})`,
i.e. `Cl₂(θ) = θ − θ log θ + Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n})`. -/
theorem hasSum_clausenTwo_horn {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasSum (fun n : ℕ => zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)))
      (Clausen.clausenTwo θ - θ + θ * Real.log θ) := by
  rw [Clausen.clausenTwo_eq_Cl_2]
  exact hasSum_Cl_2_horn h0 h2

end Polylog.ClausenHorn
