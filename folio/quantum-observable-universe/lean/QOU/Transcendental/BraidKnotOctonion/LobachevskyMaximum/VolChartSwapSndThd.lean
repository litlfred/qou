import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.VolChartSwap

/-!
# `LobachevskyMaximum`, step 13 of 17: `volChart_swap_snd_thd`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 volChart_swap_snd_thd
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

theorem volChart_swap_snd_thd (p : ℝ × ℝ) :
    volChart ((p.1, Real.pi - p.1 - p.2) : ℝ × ℝ) = volChart p := by
  unfold volChart
  rw [show Real.pi - p.1 - (Real.pi - p.1 - p.2) = p.2 by ring]
  ring

end IdealTetrahedronConcavity
