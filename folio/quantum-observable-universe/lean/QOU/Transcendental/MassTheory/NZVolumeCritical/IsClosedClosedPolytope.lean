import QOU.Transcendental.MassTheory.NZVolumeCritical.RegulatorPosOfIsVolMax

/-!
# `NZVolumeCritical`, step 9 of 13: `isClosed_closedPolytope`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 isClosed_closedPolytope
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem isClosed_closedPolytope (A B : Module.End ℤ (ι → ℤ)) : IsClosed (closedPolytope A B) := by
  have h1 : IsClosed {p : (ι → ℝ) × (ι → ℝ) |
      ∀ j, 0 ≤ p.1 j ∧ 0 ≤ p.2 j ∧ p.1 j + p.2 j ≤ π} := by
    simp only [Set.setOf_forall, Set.setOf_and]
    refine isClosed_iInter fun j => ?_
    refine (isClosed_le continuous_const (by fun_prop)).inter
      ((isClosed_le continuous_const (by fun_prop)).inter
        (isClosed_le (by fun_prop) continuous_const))
  have h2 : IsClosed {p : (ι → ℝ) × (ι → ℝ) | Glue A B p.1 p.2} := by
    simp only [Glue, Set.setOf_forall]
    exact isClosed_iInter fun k => isClosed_eq (by fun_prop) continuous_const
  exact h1.inter h2

end
end QOU.Archimedean.NZVolumeCritical
