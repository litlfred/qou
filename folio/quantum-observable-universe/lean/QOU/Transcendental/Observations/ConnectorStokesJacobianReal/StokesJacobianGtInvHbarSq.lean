import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.StokesJacobianSubHbarGe

/-!
# `ConnectorStokesJacobianReal`, step 7 of 11: `stokesJacobian_gt_inv_hbar_sq`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T3 stokesJacobian_gt_inv_hbar_sq
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-- `F(q) > 1/ℏ_q²` for every `q > 1`. -/
theorem stokesJacobian_gt_inv_hbar_sq {q : ℝ} (hq : 1 < q) :
    1 / hbarQ q ^ 2 < stokesJacobian q := by
  have := stokesJacobian_sub_hbar_ge hq
  linarith

end QOU.Observations.ConnectorStokesJacobian
