import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.HasDerivAtLob
import QOU.Transcendental.MassTheory.LobBarrier.TendstoNegLogTwoSinAtTop

/-!
# `LobBarrier`, step 3 of 7: `tendsto_deriv_Lob_atTop`

Split from `QOU.Transcendental.MassTheory.LobBarrier` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobBarrier.lean`.

Archimedean step: T2 tendsto_deriv_Lob_atTop
-/

open Filter Topology Real
namespace QOU.Archimedean.LobBarrier
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The barrier property: `Λ′(t) → +∞` as `t → 0⁺`.**  The volume gradient
pushes every angle away from `0`, so the ascent never reaches a face from
inside. -/
theorem tendsto_deriv_Lob_atTop :
    Tendsto (deriv BlochWignerLobachevsky.Lob) (𝓝[>] 0) atTop := by
  refine tendsto_neg_log_two_sin_atTop.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT Real.pi_pos] with t ht
  exact ((QOU.Knot.Rivin.hasDerivAt_Lob ht.1 ht.2).deriv).symm

end QOU.Archimedean.LobBarrier
