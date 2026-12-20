import QOU.Transcendental.MassTheory.NZVolumeCritical.IsClosedClosedPolytope

/-!
# `NZVolumeCritical`, step 10 of 13: `isCompact_closedPolytope`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 isCompact_closedPolytope
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem isCompact_closedPolytope (A B : Module.End ℤ (ι → ℤ)) : IsCompact (closedPolytope A B) := by
  refine Metric.isCompact_of_isClosed_isBounded (isClosed_closedPolytope A B) ?_
  refine (Metric.isBounded_iff_subset_closedBall 0).2 ⟨π, fun p hp => ?_⟩
  rw [Metric.mem_closedBall, dist_zero_right, Prod.norm_def, max_le_iff]
  have hb : ∀ j, |p.1 j| ≤ π ∧ |p.2 j| ≤ π := fun j => by
    obtain ⟨a, b, c⟩ := hp.1 j
    exact ⟨by rw [abs_of_nonneg a]; linarith, by rw [abs_of_nonneg b]; linarith⟩
  exact ⟨(pi_norm_le_iff_of_nonneg pi_pos.le).2 fun j => by
      rw [Real.norm_eq_abs]; exact (hb j).1,
    (pi_norm_le_iff_of_nonneg pi_pos.le).2 fun j => by rw [Real.norm_eq_abs]; exact (hb j).2⟩

end
end QOU.Archimedean.NZVolumeCritical
