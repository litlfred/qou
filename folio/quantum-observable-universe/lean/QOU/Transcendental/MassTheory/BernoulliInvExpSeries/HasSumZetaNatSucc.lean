import QOU.Transcendental.MassTheory.BernoulliInvExpSeries.HasSumInvExpSubOne

/-!
# `BernoulliInvExpSeries`, step 4 of 5: `hasSum_zeta_nat_succ`

Split from `QOU.Transcendental.MassTheory.BernoulliInvExpSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BernoulliInvExpSeries.lean`.

Archimedean step: T2 hasSum_zeta_nat_succ
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BernoulliInvExpSeries

open Real Complex

/-- Euler, shifted to `n ≥ 1`: `Σ_{n ≥ 0} 1/(n+1)^{2k} = (−1)^{k+1} 2^{2k−1} π^{2k} B_{2k}/(2k)!`. -/
theorem hasSum_zeta_nat_succ {k : ℕ} (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ (2 * k))
      ((-1) ^ (k + 1) * 2 ^ (2 * k - 1) * π ^ (2 * k) * bernoulli (2 * k) / (2 * k).factorial) := by
  have h := (hasSum_nat_add_iff' 1).mpr (hasSum_zeta_nat hk)
  have hk2 : 2 * k ≠ 0 := by omega
  simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero, zero_pow hk2, div_zero,
    sub_zero, Nat.cast_add, Nat.cast_one] at h
  exact h

end BernoulliInvExpSeries
end QOU.Archimedean
