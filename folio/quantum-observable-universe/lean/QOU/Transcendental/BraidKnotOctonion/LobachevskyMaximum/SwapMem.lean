import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.VolChartSwapSndThd

/-!
# `LobachevskyMaximum`, step 14 of 17: `swap_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 swap_mem
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

theorem swap_mem {p : ℝ × ℝ} (hp : p ∈ angleSimplex) :
    ((p.2, p.1) : ℝ × ℝ) ∈ angleSimplex :=
  ⟨hp.2.1, hp.1, by have := hp.2.2; simpa using by linarith⟩

end IdealTetrahedronConcavity
