import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `LobBarrier`, step 1 of 7: `tendsto_two_sin_nhdsGT`

Split from `QOU.Transcendental.MassTheory.LobBarrier` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobBarrier.lean`.

Archimedean step: T2 tendsto_two_sin_nhdsGT
-/

open Filter Topology Real
namespace QOU.Archimedean.LobBarrier
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `2 sin t → 0⁺` as `t → 0⁺`. -/
theorem tendsto_two_sin_nhdsGT :
    Tendsto (fun t : ℝ => 2 * Real.sin t) (𝓝[>] 0) (𝓝[>] 0) := by
  apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
  · have h : Tendsto (fun t : ℝ => 2 * Real.sin t) (𝓝 0) (𝓝 (2 * Real.sin 0)) :=
      ((continuous_const.mul continuous_sin).tendsto 0)
    simpa using h.mono_left nhdsWithin_le_nhds
  · filter_upwards [Ioo_mem_nhdsGT Real.pi_pos] with t ht
    exact mul_pos two_pos (Real.sin_pos_of_pos_of_lt_pi ht.1 ht.2)

end QOU.Archimedean.LobBarrier
