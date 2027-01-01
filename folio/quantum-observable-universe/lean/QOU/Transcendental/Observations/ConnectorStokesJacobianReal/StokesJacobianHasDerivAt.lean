import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Order.Filter.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Observations.ConnectorStokesJacobian

/-!
# `ConnectorStokesJacobianReal`, step 1 of 11: `stokesJacobian_hasDerivAt`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T3 stokesJacobian_hasDerivAt
-/

namespace QOU.Observations.ConnectorStokesJacobian

open Real Filter Topology Finset

/-- The Stokes Jacobian `F(q) = q / (ln q)²`. -/
noncomputable def stokesJacobian (q : ℝ) : ℝ := q / (Real.log q) ^ 2

/-- `ℏ_q = 1 − q⁻¹`. -/
noncomputable def hbarQ (q : ℝ) : ℝ := hbarQAlg q

/-! ## Item 1: the chain rule -/

/-- **Chain rule.** For `q > 1`, `d/dℏ [−Vol / (−log(1 − ℏ))]` at `ℏ = 1 − 1/q`
equals `Vol · q / (ln q)²`. -/
theorem stokesJacobian_hasDerivAt (V q : ℝ) (hq : 1 < q) :
    HasDerivAt (fun h : ℝ => -V / (-Real.log (1 - h)))
      (V * stokesJacobian q) (hbarQ q) := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have h1 : 1 - hbarQ q = 1 / q := by
    simp only [hbarQ, hbarQAlg, QStep.stepBwd, Ring.inverse_eq_inv', ← one_div]; ring
  have hne1 : 1 - hbarQ q ≠ 0 := by rw [h1]; positivity
  have hlog : Real.log (1 - hbarQ q) = -Real.log q := by
    rw [h1, one_div, Real.log_inv]
  have hlogq : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  have hsub : HasDerivAt (fun h : ℝ => 1 - h) (-1) (hbarQ q) := by
    simpa using (hasDerivAt_id (hbarQ q)).const_sub 1
  have hl : HasDerivAt (fun h : ℝ => -Real.log (1 - h)) (-((-1) / (1 - hbarQ q)))
      (hbarQ q) := (hsub.log hne1).neg
  have hden : -Real.log (1 - hbarQ q) ≠ 0 := by rw [hlog]; simpa using hlogq
  have hd := (hasDerivAt_const (hbarQ q) (-V)).div hl hden
  refine hd.congr_deriv ?_
  rw [hlog, h1]
  unfold stokesJacobian
  field_simp
  ring

end QOU.Observations.ConnectorStokesJacobian
