import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `LobachevskyDerivative`, step 2 of 8: `differentiableAt_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiableAt_Lob
-/

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller

open _root_.BlochWignerLobachevsky

open Real

/-- `Λ` is differentiable on `(0, π)`. -/
theorem differentiableAt_Lob {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    DifferentiableAt ℝ Lob t :=
  (hasDerivAt_Lob h0 hπ).differentiableAt

end QOU.Archimedean
