import QOU.Transcendental.MassTheory.NZVolumeCritical.ContinuousTotV

/-!
# `NZVolumeCritical`, step 12 of 13: `exists_isMaxOn_closedPolytope`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_isMaxOn_closedPolytope
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The volume attains a maximum on the closed polytope**, whenever it is nonempty. -/
theorem exists_isMaxOn_closedPolytope {A B : Module.End ℤ (ι → ℤ)}
    (hne : (closedPolytope A B).Nonempty) :
    ∃ p ∈ closedPolytope A B, IsMaxOn (fun q => totV q.1 q.2) (closedPolytope A B) p :=
  (isCompact_closedPolytope A B).exists_isMaxOn hne continuous_totV.continuousOn

end
end QOU.Archimedean.NZVolumeCritical
