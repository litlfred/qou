import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.StokesJacobianHasDerivAt

/-!
# `ConnectorStokesJacobianReal`, step 2 of 11: `stokesJacobian_sub_hbar_bounds`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T3 stokesJacobian_sub_hbar_bounds
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-! ## Item 2: the `1/12` asymptotic (via `stokesJacobian_sub_hbar_bounds_alg`) -/

/-- **Two-sided bound** (item 2). For `x > 0`, `eˣ/x² − 1/(1 − e⁻ˣ)² ≥ 1/12`;
for `0 < x ≤ 1/2` also `≤ 1/12 + x/4`. -/
theorem stokesJacobian_sub_hbar_bounds {x : ℝ} (hx : 0 < x) :
    1 / 12 ≤ Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2 ∧
      (x ≤ 1 / 2 → Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2 ≤ 1 / 12 + x / 4) := by
  have remainder_nonneg : 0 ≤ Real.exp x - 1 - taylor4 x := by
    have h := Real.sum_le_exp_of_nonneg hx.le 5
    simp [Finset.sum_range_succ, Nat.factorial, taylor4] at h ⊢
    linarith
  have remainder_le : x ≤ 1 / 2 → Real.exp x - 1 - taylor4 x ≤ x ^ 5 / 100 := by
    intro hx2
    have h := Real.exp_bound' hx.le (by linarith : x ≤ 1) (n := 5) (by norm_num)
    simp [Finset.sum_range_succ, Nat.factorial, taylor4] at h ⊢
    nlinarith [pow_nonneg hx.le 5]
  have h := stokesJacobian_sub_hbar_bounds_alg (E := Real.exp x) hx remainder_nonneg remainder_le
  rwa [← Real.exp_neg] at h

end QOU.Observations.ConnectorStokesJacobian
