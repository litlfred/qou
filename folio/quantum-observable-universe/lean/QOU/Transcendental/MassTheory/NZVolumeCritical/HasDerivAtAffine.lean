import QOU.Transcendental.MassTheory.NZVolumeCritical

/-!
# `NZVolumeCritical`, step 1 of 13: `hasDerivAt_affine`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_affine
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem hasDerivAt_affine (a u : ℝ) : HasDerivAt (fun t : ℝ => a + t * u) u 0 := by
  simpa using ((hasDerivAt_id (0 : ℝ)).mul_const u).const_add a

end
end QOU.Archimedean.NZVolumeCritical
