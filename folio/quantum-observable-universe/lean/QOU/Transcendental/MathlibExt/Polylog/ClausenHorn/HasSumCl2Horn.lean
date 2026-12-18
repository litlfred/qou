import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumHornTerm

/-!
# `ClausenHorn`, step 16 of 19: `hasSum_Cl_2_horn`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 hasSum_Cl_2_horn
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Clausen horn series** (Lewin (4.28)), corpus `Cl_2` form. For `0 < θ < 2π`,
`Cl₂(θ) − θ + θ log θ = Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n})`
(the `n = 0` term is `0` because of the factor `1/n`). -/
theorem hasSum_Cl_2_horn {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasSum (fun n : ℕ => zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)))
      (ClausenFunctionMathlibFiller.Cl_2 θ - θ + θ * Real.log θ) := by
  refine (hasSum_nat_add_iff' 1).1 ?_
  simp only [Finset.sum_range_one, Nat.cast_zero, zero_mul, mul_zero, zero_add, div_zero,
    sub_zero]
  convert hasSum_hornTerm h0 h2 using 1
  funext m
  simp only [hornTerm]
  push_cast
  ring

end Polylog.ClausenHorn
