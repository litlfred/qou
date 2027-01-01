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
    simp [Finset.sum_range_succ, Nat.factorial, taylor4, Ring.inverse_eq_inv'] at h ⊢
    linarith
  have remainder_le : 2 * x ≤ 1 → 100 * (Real.exp x - 1 - taylor4 x) ≤ x ^ 5 := by
    intro hx2
    have h := Real.exp_bound' hx.le (by linarith : x ≤ 1) (n := 5) (by norm_num)
    simp [Finset.sum_range_succ, Nat.factorial, taylor4, Ring.inverse_eq_inv'] at h ⊢
    nlinarith [pow_nonneg hx.le 5]
  have hE1 : Real.exp x - 1 ≠ 0 := by linarith [Real.one_lt_exp_iff.mpr hx]
  have h := stokesJacobian_sub_hbar_bounds_alg (E := Real.exp x) hx
    (isUnit_iff_ne_zero.mpr (by norm_num))
    (isUnit_iff_ne_zero.mpr (by norm_num))
    (isUnit_iff_ne_zero.mpr (Real.exp_pos x).ne')
    (isUnit_iff_ne_zero.mpr hE1)
    (isUnit_iff_ne_zero.mpr hx.ne')
    remainder_nonneg remainder_le
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv, one_div, ← Real.exp_neg] at h
  exact ⟨by simpa [one_div] using h.1, fun hx2 => by simpa [one_div] using h.2 (by linarith)⟩

end QOU.Observations.ConnectorStokesJacobian
