import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.RegularMemAngleSimplex

/-!
# `IdealTetrahedronVolumeConcavity`, step 10 of 11: `octahedral_mem_angleSimplex`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 octahedral_mem_angleSimplex
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- The octahedral shape `(π/2, π/4, π/4)` — the L6a4 symmetric point, and the
`q → 1` Descartes shape — lies in the open simplex. -/
theorem octahedral_mem_angleSimplex :
    ((Real.pi / 2, Real.pi / 4) : ℝ × ℝ) ∈ angleSimplex :=
  ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩

end IdealTetrahedronConcavity
