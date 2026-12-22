import QOU.Transcendental.BraidKnotOctonion.LobNearZero.IntegralLogTwoMul
import QOU.Transcendental.BraidKnotOctonion.LobNearZero

/-!
# `LobNearZero`, step 5 of 7: `continuousOn_logSinc`

Split from `QOU.Transcendental.BraidKnotOctonion.LobNearZero` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 continuousOn_logSinc
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `logSinc` is continuous on any `[a,b] ⊂ (0, π)` — it is differentiable
there (`hasDerivAt_logSinc`). -/
theorem continuousOn_logSinc {a b : ℝ} (ha : 0 < a) (hb : b < π) :
    ContinuousOn logSinc (Set.Icc a b) := by
  intro x hx
  rw [Set.mem_Icc] at hx
  exact (hasDerivAt_logSinc (lt_of_lt_of_le ha hx.1)
    (lt_of_le_of_lt hx.2 hb)).continuousAt.continuousWithinAt

end QOU.Knot.FigureEightVolume
