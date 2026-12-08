import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobDuplication

/-!
# `LobachevskyMaximum`, step 5 of 17: `angleSimplex_subset_closed`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 angleSimplex_subset_closed
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-! ### The closed simplex -/

/-- The CLOSED angle simplex.  Compact, so a maximum exists on it. -/
def closedSimplex : Set (ℝ × ℝ) :=
  {p | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ Real.pi}

theorem angleSimplex_subset_closed : angleSimplex ⊆ closedSimplex := by
  rintro p ⟨h1, h2, h3⟩
  exact ⟨h1.le, h2.le, h3.le⟩

end IdealTetrahedronConcavity
