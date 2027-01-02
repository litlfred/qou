import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.InvHbarQSqEqStokesJacobianMulAhatSq

/-!
# `ConnectorStokesJacobianReal`, step 10 of 11: `hasSum_inv_pow_inv_hbarQ`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T2 hasSum_inv_pow_inv_hbarQ
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-! ## Item 6: lattice sum versus integral -/

/-- `Σ_{n ≥ 0} q^{-n} = 1/ℏ_q` for `q > 1`. -/
theorem hasSum_inv_pow_inv_hbarQ {q : ℝ} (hq : 1 < q) :
    HasSum (fun n : ℕ => (q⁻¹) ^ n) (hbarQ q)⁻¹ := by
  have h0 : 0 ≤ q⁻¹ := inv_nonneg.2 (by linarith)
  have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have h := hasSum_geometric_of_lt_one h0 h1
  simp only [hbarQ, hbarQAlg, QStep.stepBwd, Ring.inverse_eq_inv']
  exact h

end QOU.Observations.ConnectorStokesJacobian
