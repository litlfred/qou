import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.SegSetIsOpen

/-!
# `IdealTetrahedronVolumeConcavity`, step 3 of 11: `segSet_lt_pi`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 segSet_lt_pi
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set
section Segment
variable (a b u v : ℝ)
variable {a b u v}

/-- Each angle is `< π` on `segSet`, because the three sum to `π`. -/
theorem segSet_lt_pi {s : ℝ} (hs : s ∈ segSet a b u v) :
    a + s * u < Real.pi ∧ b + s * v < Real.pi ∧
      Real.pi - a - b + s * (-u - v) < Real.pi := by
  obtain ⟨h1, h2, h3⟩ := hs
  refine ⟨by nlinarith, by nlinarith, by nlinarith⟩

end Segment
end IdealTetrahedronConcavity
