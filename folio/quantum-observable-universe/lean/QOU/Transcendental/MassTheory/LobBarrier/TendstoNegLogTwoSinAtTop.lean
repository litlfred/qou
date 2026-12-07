import QOU.Transcendental.MassTheory.LobBarrier.TendstoTwoSinNhdsGT

/-!
# `LobBarrier`, step 2 of 7: `tendsto_neg_log_two_sin_atTop`

Split from `QOU.Transcendental.MassTheory.LobBarrier` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobBarrier.lean`.

Archimedean step: T2 tendsto_neg_log_two_sin_atTop
-/

open Filter Topology Real
namespace QOU.Archimedean.LobBarrier
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`−log(2 sin t) → +∞` as `t → 0⁺`.** -/
theorem tendsto_neg_log_two_sin_atTop :
    Tendsto (fun t : ℝ => -Real.log (2 * Real.sin t)) (𝓝[>] 0) atTop :=
  tendsto_neg_atBot_atTop.comp (Real.tendsto_log_nhdsGT_zero.comp tendsto_two_sin_nhdsGT)

end QOU.Archimedean.LobBarrier
