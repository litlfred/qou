import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.AngleSimplexSubsetClosed

/-!
# `LobachevskyMaximum`, step 6 of 17: `isClosed_closedSimplex`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 isClosed_closedSimplex
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

theorem isClosed_closedSimplex : IsClosed closedSimplex := by
  have h : closedSimplex = {p : ℝ × ℝ | 0 ≤ p.1} ∩
      ({p : ℝ × ℝ | 0 ≤ p.2} ∩ {p : ℝ × ℝ | p.1 + p.2 ≤ Real.pi}) := by
    ext p; simp [closedSimplex]
  rw [h]
  exact (isClosed_le continuous_const continuous_fst).inter
    ((isClosed_le continuous_const continuous_snd).inter
      (isClosed_le (continuous_fst.add continuous_snd) continuous_const))

end IdealTetrahedronConcavity
