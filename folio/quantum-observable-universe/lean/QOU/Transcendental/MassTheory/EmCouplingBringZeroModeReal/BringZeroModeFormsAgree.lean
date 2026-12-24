import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal.BringZeroModeGenusDetermined

/-!
# `EmCouplingBringZeroModeReal`, step 5 of 6: `bringZeroMode_forms_agree`

Split from `QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EmCouplingBringZeroModeReal.lean`.

Archimedean step: T1 bringZeroMode_forms_agree
-/

set_option autoImplicit false
namespace QOU.Archimedean

theorem bringZeroMode_forms_agree :
    hodgeRatio 4 = firstBetti (4 : ℝ) / gaussBonnetArea 4
      ∧ firstBetti (4 : ℝ) / gaussBonnetArea 4 = bringGroupHomologyRatio := by
  refine ⟨?_, ?_⟩
  · rw [hodgeRatio_at_g4, bringZeroMode_genus_determined]
  · rw [← bringZeroMode_genus_determined]
    exact bring_group_homology_ratio_exact.symm

end QOU.Archimedean
