import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.StrictConcaveOnVolChart

/-!
# `IdealTetrahedronVolumeConcavity`, step 9 of 11: `regular_mem_angleSimplex`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 regular_mem_angleSimplex
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- The regular ideal tetrahedron `(π/3, π/3, π/3)` lies in the open simplex. -/
theorem regular_mem_angleSimplex :
    ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) ∈ angleSimplex :=
  ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩

end IdealTetrahedronConcavity
