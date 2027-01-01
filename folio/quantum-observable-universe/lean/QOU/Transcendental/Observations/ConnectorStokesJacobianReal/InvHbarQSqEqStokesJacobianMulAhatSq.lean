import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.InvOneSubExpNegSqEq

/-!
# `ConnectorStokesJacobianReal`, step 9 of 11: `inv_hbarQ_sq_eq_stokesJacobian_mul_Ahat_sq`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T3 inv_hbarQ_sq_eq_stokesJacobian_mul_Ahat_sq
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-- **`q`-form.** For `q > 1`, `1/ℏ_q² = F(q) · Â(ln q)²`. -/
theorem inv_hbarQ_sq_eq_stokesJacobian_mul_Ahat_sq {q : ℝ} (hq : 1 < q) :
    1 / hbarQ q ^ 2 = stokesJacobian q * Ahat (Real.log q) ^ 2 := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have hl : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  have h := inv_one_sub_exp_neg_sq_eq hl
  rw [Real.exp_neg, Real.exp_log hq0] at h
  simp only [hbarQ, hbarQAlg, QStep.stepBwd, Ring.inverse_eq_inv', ← one_div]
  unfold stokesJacobian
  rw [one_div q, h]

end QOU.Observations.ConnectorStokesJacobian
