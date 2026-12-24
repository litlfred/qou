import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.ExistsIsMaxOnAngleSimplex

/-!
# `LobachevskyMaximum`, step 12 of 17: `volChart_swap`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 volChart_swap
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-! ### The two generating symmetries -/

theorem volChart_swap (p : ℝ × ℝ) : volChart ((p.2, p.1) : ℝ × ℝ) = volChart p := by
  unfold volChart
  rw [show Real.pi - p.2 - p.1 = Real.pi - p.1 - p.2 by ring]
  ring

end IdealTetrahedronConcavity
