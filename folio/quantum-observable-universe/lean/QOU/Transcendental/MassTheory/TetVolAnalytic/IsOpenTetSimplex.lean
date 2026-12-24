import QOU.Transcendental.MassTheory.LobAnalytic
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave

/-!
# `TetVolAnalytic`, step 1 of 7: `isOpen_tetSimplex`

Split from `QOU.Transcendental.MassTheory.TetVolAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TetVolAnalytic.lean`.

Archimedean step: T1 isOpen_tetSimplex
-/

namespace QOU.Archimedean
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Real Set

/-- **The open angle simplex is open.**  It is the intersection of three
preimages of open half-lines under continuous coordinate maps. -/
theorem isOpen_tetSimplex : IsOpen tetSimplex := by
  have h : tetSimplex
      = {p : ℝ × ℝ | 0 < p.1} ∩ {p : ℝ × ℝ | 0 < p.2}
        ∩ {p : ℝ × ℝ | p.1 + p.2 < Real.pi} := by
    ext p; simp [tetSimplex, and_assoc]
  rw [h]
  exact ((isOpen_lt continuous_const continuous_fst).inter
      (isOpen_lt continuous_const continuous_snd)).inter
    (isOpen_lt (continuous_fst.add continuous_snd) continuous_const)

end QOU.Archimedean
