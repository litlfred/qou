import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.StokesJacobianPos

/-!
# `ConnectorStokesJacobianReal`, step 6 of 11: `stokesJacobian_sub_hbar_ge`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T3 stokesJacobian_sub_hbar_ge
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-- `F(q) − 1/ℏ_q² ≥ 1/12` for every `q > 1`. -/
theorem stokesJacobian_sub_hbar_ge {q : ℝ} (hq : 1 < q) :
    1 / 12 ≤ stokesJacobian q - 1 / hbarQ q ^ 2 := by
  have hq0 : (0 : ℝ) < q := lt_trans one_pos hq
  have hsub : stokesJacobian q - 1 / hbarQ q ^ 2 =
      Real.exp (Real.log q) / (Real.log q) ^ 2 -
        1 / (1 - Real.exp (-Real.log q)) ^ 2 := by
    unfold stokesJacobian
    simp only [hbarQ, hbarQAlg, QStep.stepBwd, Ring.inverse_eq_inv', ← one_div]
    rw [Real.exp_log hq0, Real.exp_neg, Real.exp_log hq0, one_div q]
  rw [hsub]
  exact (stokesJacobian_sub_hbar_bounds (Real.log_pos hq)).1

end QOU.Observations.ConnectorStokesJacobian
