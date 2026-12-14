import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.TendstoStokesJacobianSubHbar

/-!
# `ConnectorStokesJacobianReal`, step 5 of 11: `stokesJacobian_pos`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T3 stokesJacobian_pos
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-! ## Item 4: signs -/

/-- `F(q) > 0` for `q > 1`. -/
theorem stokesJacobian_pos {q : ℝ} (hq : 1 < q) : 0 < stokesJacobian q := by
  have : 0 < Real.log q := Real.log_pos hq
  unfold stokesJacobian; positivity

end QOU.Observations.ConnectorStokesJacobian
