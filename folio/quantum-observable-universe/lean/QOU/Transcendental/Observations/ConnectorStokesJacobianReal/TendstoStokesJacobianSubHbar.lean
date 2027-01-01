import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.TendstoExpDivSqSubHbar

/-!
# `ConnectorStokesJacobianReal`, step 4 of 11: `tendsto_stokesJacobian_sub_hbar`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T2 tendsto_stokesJacobian_sub_hbar
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-- **`q → 1⁺` limit** (item 2): `q/(ln q)² − 1/ℏ_q² → 1/12`. -/
theorem tendsto_stokesJacobian_sub_hbar :
    Tendsto (fun q : ℝ => stokesJacobian q - 1 / hbarQ q ^ 2) (𝓝[>] 1) (𝓝 (1 / 12)) := by
  have hlog : Tendsto Real.log (𝓝[>] 1) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
    · have h := (Real.continuousAt_log one_ne_zero).tendsto
      rw [Real.log_one] at h
      exact h.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with q hq
      exact Real.log_pos hq
  have hc := tendsto_exp_div_sq_sub_hbar.comp hlog
  refine hc.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with q hq
  have hq0 : (0 : ℝ) < q := lt_trans one_pos hq
  simp only [Function.comp]
  have hsub : stokesJacobian q - 1 / hbarQ q ^ 2 =
      Real.exp (Real.log q) / (Real.log q) ^ 2 -
        1 / (1 - Real.exp (-Real.log q)) ^ 2 := by
    unfold stokesJacobian
    simp only [hbarQ, hbarQAlg, QStep.stepBwd, Ring.inverse_eq_inv', ← one_div]
    rw [Real.exp_log hq0, Real.exp_neg, Real.exp_log hq0, one_div q]
  rw [hsub]

end QOU.Observations.ConnectorStokesJacobian
