import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.DifferentiableAtLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `LobachevskyDerivative`, step 3 of 8: `deriv_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_Lob
-/

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller

open _root_.BlochWignerLobachevsky

open Real

/-- `deriv Λ t = −log(2 sin t)` on `(0, π)`, the `deriv`-form of
`hasDerivAt_Lob`. -/
theorem deriv_Lob {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    deriv Lob t = -Real.log (2 * Real.sin t) :=
  (hasDerivAt_Lob h0 hπ).deriv

end QOU.Archimedean
