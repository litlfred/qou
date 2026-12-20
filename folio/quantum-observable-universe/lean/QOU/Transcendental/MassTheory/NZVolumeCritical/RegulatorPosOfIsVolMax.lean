import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsNzSolutionOfIsVolMax

/-!
# `NZVolumeCritical`, step 8 of 13: `regulator_pos_of_isVolMax`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 regulator_pos_of_isVolMax
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The regulator of a volume maximum is positive**, so its Bloch class is nonzero. -/
theorem regulator_pos_of_isVolMax [Nonempty ι] {A B : Module.End ℤ (ι → ℤ)} (hS : NZSymm A B)
    {α β : ι → ℝ} (h : IsVolMax A B α β) :
    ∃ s : NeumannZagierBloch.NZSolution ℂ ι (LinearMap.toMatrix' (A : (ι → ℤ) →ₗ[ℤ] (ι → ℤ))) (LinearMap.toMatrix' (B : (ι → ℤ) →ₗ[ℤ] (ι → ℤ))),
      0 < NahmRegulator.regulator (NeumannZagierBloch.nzClass s) := by
  obtain ⟨s, hs⟩ := exists_nzSolution_of_isVolMax hS h
  exact ⟨s, regulator_nzClass_pos s fun j => (hs j).2⟩

end
end QOU.Archimedean.NZVolumeCritical
