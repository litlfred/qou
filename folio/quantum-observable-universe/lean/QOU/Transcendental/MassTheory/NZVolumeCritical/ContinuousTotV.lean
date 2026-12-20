import QOU.Transcendental.MassTheory.NZVolumeCritical.IsCompactClosedPolytope

/-!
# `NZVolumeCritical`, step 11 of 13: `continuous_totV`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 continuous_totV
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem continuous_totV : Continuous fun p : (ι → ℝ) × (ι → ℝ) => totV p.1 p.2 := by
  unfold totV tetV
  refine continuous_finset_sum _ fun j _ => ?_
  exact ((continuous_Lob.comp (by fun_prop)).add (continuous_Lob.comp (by fun_prop))).sub
    (continuous_Lob.comp (by fun_prop))

end
end QOU.Archimedean.NZVolumeCritical
