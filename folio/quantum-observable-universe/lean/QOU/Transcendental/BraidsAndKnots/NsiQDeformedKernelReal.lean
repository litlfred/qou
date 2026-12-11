import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.MetricSpace.Basic
import QOU.BraidsAndKnots.nsi_q_deformed_kernel

/-!
# Transcendental / Filter Companion for `QOU.BraidsAndKnots.nsi_q_deformed_kernel`

Derives the `Filter.Tendsto ... Filter.atTop` punctured-neighbourhood divergence on `ℝ`
directly from the ordered-field theorem `nsi_q_kernel_hard_singularity` behind
`QOU/Transcendental/` (bean `qou-dk7p`).
-/

namespace QOU.BraidsAndKnots

open Filter Topology

/-- Filter-divergence corollary over `ℝ` of `nsi_q_kernel_hard_singularity`. -/
theorem nsi_q_kernel_hard_singularity_tendsto {q : ℝ} (hq0 : q ≠ 0) (hq1 : q ≠ 1) :
    Filter.Tendsto (fun r => |qDeformedKernel q r|)
      (nhdsWithin (hbarQ q) {r : ℝ | r ≠ hbarQ q}) Filter.atTop := by
  rw [Filter.tendsto_atTop]
  intro B
  set M : ℝ := max B 1
  have hM : 0 < M := lt_of_lt_of_le one_pos (le_max_right B 1)
  obtain ⟨δ, hδ, hbound⟩ := nsi_q_kernel_hard_singularity hq0 hq1 M hM
  have hball : Metric.ball (hbarQ q) δ ∈ nhds (hbarQ q) := Metric.ball_mem_nhds _ hδ
  filter_upwards [nhdsWithin_le_nhds hball, eventually_mem_nhdsWithin] with r hr hne
  rw [Metric.mem_ball, Real.dist_eq] at hr
  exact le_trans (le_max_left B 1) (le_of_lt (hbound r hne hr))

end QOU.BraidsAndKnots
