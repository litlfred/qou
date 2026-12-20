import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.DerivDerivLobNeg
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `LobachevskyDerivative`, step 8 of 8: `deriv_deriv_Lob_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_deriv_Lob_pos
-/

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller

open _root_.BlochWignerLobachevsky

open Real

/-- **`Λ'' > 0` on `(π/2, π)`** — the companion to `deriv_deriv_Lob_neg`, making
the non-concavity of `Λ` on `(0, π)` explicit rather than implied. -/
theorem deriv_deriv_Lob_pos {t : ℝ} (h0 : π / 2 < t) (hπ : t < π) :
    0 < deriv (deriv Lob) t := by
  have h0' : 0 < t := by linarith [Real.pi_pos]
  rw [deriv_deriv_Lob h0' hπ]
  have hs : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi h0' hπ
  have hc : Real.cos t < 0 := Real.cos_neg_of_pi_div_two_lt_of_lt h0 (by linarith)
  have : Real.cos t / Real.sin t < 0 := div_neg_of_neg_of_pos hc hs
  linarith

end QOU.Archimedean
