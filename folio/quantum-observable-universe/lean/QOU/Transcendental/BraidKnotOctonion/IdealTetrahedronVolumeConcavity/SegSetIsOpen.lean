import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.AngleSimplexConvex

/-!
# `IdealTetrahedronVolumeConcavity`, step 2 of 11: `segSet_isOpen`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 segSet_isOpen
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set
section Segment
variable (a b u v : ℝ)

theorem segSet_isOpen : IsOpen (segSet a b u v) := by
  have h : segSet a b u v =
      ((fun t : ℝ => a + t * u) ⁻¹' Ioi 0) ∩
        (((fun t : ℝ => b + t * v) ⁻¹' Ioi 0) ∩
          ((fun t : ℝ => Real.pi - a - b + t * (-u - v)) ⁻¹' Ioi 0)) := by
    ext t; simp [segSet]
  rw [h]
  exact (isOpen_Ioi.preimage (by fun_prop)).inter
    ((isOpen_Ioi.preimage (by fun_prop)).inter (isOpen_Ioi.preimage (by fun_prop)))

end Segment
end IdealTetrahedronConcavity
