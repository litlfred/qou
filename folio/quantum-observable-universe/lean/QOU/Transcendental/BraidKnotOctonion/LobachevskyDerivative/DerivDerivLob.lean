import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.HasDerivAtDerivLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `LobachevskyDerivative`, step 6 of 8: `deriv_deriv_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_deriv_Lob
-/

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller

open _root_.BlochWignerLobachevsky

open Real

/-- `Λ''(t) = −cot t`, in `deriv`-of-`deriv` form. -/
theorem deriv_deriv_Lob {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    deriv (deriv Lob) t = -(Real.cos t / Real.sin t) :=
  (hasDerivAt_deriv_Lob h0 hπ).deriv

end QOU.Archimedean
