import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.SwapMem

/-!
# `LobachevskyMaximum`, step 15 of 17: `swap_snd_thd_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 swap_snd_thd_mem
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

theorem swap_snd_thd_mem {p : ℝ × ℝ} (hp : p ∈ angleSimplex) :
    ((p.1, Real.pi - p.1 - p.2) : ℝ × ℝ) ∈ angleSimplex := by
  obtain ⟨h1, h2, h3⟩ := hp
  exact ⟨h1, by simpa using by linarith, by simpa using by linarith⟩

end IdealTetrahedronConcavity
