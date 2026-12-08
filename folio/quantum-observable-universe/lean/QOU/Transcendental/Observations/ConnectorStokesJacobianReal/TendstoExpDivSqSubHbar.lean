import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.StokesJacobianSubHbarBounds

/-!
# `ConnectorStokesJacobianReal`, step 3 of 11: `tendsto_exp_div_sq_sub_hbar`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T2 tendsto_exp_div_sq_sub_hbar
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-- **`x → 0⁺` limit** (item 2): `eˣ/x² − 1/(1 − e⁻ˣ)² → 1/12`. -/
theorem tendsto_exp_div_sq_sub_hbar :
    Tendsto (fun x : ℝ => Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2)
      (𝓝[>] 0) (𝓝 (1 / 12)) := by
  have hup : Tendsto (fun x : ℝ => 1 / 12 + x / 4) (𝓝[>] 0) (𝓝 (1 / 12)) := by
    have : Tendsto (fun x : ℝ => 1 / 12 + x / 4) (𝓝 0) (𝓝 (1 / 12 + 0 / 4)) :=
      tendsto_const_nhds.add (tendsto_id.div_const 4)
    simpa using this.mono_left nhdsWithin_le_nhds
  have hev : ∀ᶠ x in 𝓝[>] (0 : ℝ), x ∈ Set.Ioo 0 (1 / 2) :=
    Ioo_mem_nhdsGT (by norm_num)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup ?_ ?_
  · filter_upwards [hev] with x hx
    exact (stokesJacobian_sub_hbar_bounds hx.1).1
  · filter_upwards [hev] with x hx
    exact (stokesJacobian_sub_hbar_bounds hx.1).2 hx.2.le

end QOU.Observations.ConnectorStokesJacobian
