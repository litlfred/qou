import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.IsClosedClosedSimplex

/-!
# `LobachevskyMaximum`, step 7 of 17: `isCompact_closedSimplex`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 isCompact_closedSimplex
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

theorem isCompact_closedSimplex : IsCompact closedSimplex := by
  refine IsCompact.of_isClosed_subset
    ((isCompact_Icc (a := (0 : ℝ)) (b := Real.pi)).prod
      (isCompact_Icc (a := (0 : ℝ)) (b := Real.pi)))
    isClosed_closedSimplex ?_
  rintro p ⟨h1, h2, h3⟩
  exact ⟨⟨h1, by linarith⟩, ⟨h2, by linarith⟩⟩

end IdealTetrahedronConcavity
