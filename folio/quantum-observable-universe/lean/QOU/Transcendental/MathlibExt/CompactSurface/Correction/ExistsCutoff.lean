import QOU.Transcendental.MathlibExt.CompactSurface.Correction.DzbarContDiffAt

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `exists_cutoff`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 exists_cutoff
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

/-- A smooth cutoff function on the plane. -/
theorem exists_cutoff {r R : ℝ} (hr : 0 < r) (hR : r < R) : ∃ χ : ℂ → ℝ, ContDiff ℝ 2 χ ∧
    (∀ w, ‖w‖ ≤ r → χ w = 1) ∧ (∀ w, R < ‖w‖ → χ w = 0) ∧ ∀ w, 0 ≤ χ w := by
  let f : ContDiffBump (0 : ℂ) := ⟨r, R, hr, hR⟩
  refine ⟨f, f.contDiff, fun w hw => f.one_of_mem_closedBall (mem_closedBall_zero_iff.2 hw),
    fun w hw => f.zero_of_le_dist ?_, fun w => f.nonneg⟩
  rw [dist_zero_right]; exact hw.le

end CompactSurface
